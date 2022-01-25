From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/undervolt: both `cfg.package` and `pkgs.undervolt` are used
Date: Tue, 25 Jan 2022 14:47:17 +0000
Message-ID: <156668.c1021258642@nixpkgs.nixlore.dev>
In-Reply-To: <156668@nixpkgs.nixlore.dev>
References: <156668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156668#issuecomment-1021258642
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for letting me know about this.

I don't think undervolt needs a specific option for a package. If you really need to tweak it, you should use an overlay. I'll remove the option.
