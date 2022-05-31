From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot rebuild NixOS with system76 kernel modules
Date: Tue, 31 May 2022 22:03:07 +0000
Message-ID: <175592.c1142681290@nixpkgs.nixlore.dev>
In-Reply-To: <175592@nixpkgs.nixlore.dev>
References: <175592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175592#issuecomment-1142681290
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, after much searching, I have found this is an upstream bug which cannot be fixed in nixpkgs itself. I have opened a PR with the upstream drivers.  https://github.com/pop-os/system76-io-dkms/issues/7
