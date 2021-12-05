From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expand support for and document systemd-cryptenroll
Date: Sun, 05 Dec 2021 08:22:56 +0000
Message-ID: <139433.c986186641@nixpkgs.nixlore.dev>
In-Reply-To: <139433@nixpkgs.nixlore.dev>
References: <139433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139433#issuecomment-986186641
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using nearly identical configuration, you may test the correctness of your setup with:
`sudo /run/current-system/systemd/lib/systemd/systemd-cryptsetup attach crypted /dev/nvme0n1p2 - tpm2-device=auto`
