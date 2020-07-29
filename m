From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Wed, 29 Jul 2020 12:36:25 +0000
Message-ID: <93955.c665638093@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-665638093
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative workaround that I'm currently using is to replace `discord` with
`(discord.override { nss = pkgs.nss_3_44; })`
in `environment.systemPackages`.
