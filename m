From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftools: strip path to the binary from prints
Date: Fri, 14 Oct 2022 08:54:15 +0000
Message-ID: <195934.rc995519937@nixpkgs.nixlore.dev>
In-Reply-To: <195934.rc995493689@nixpkgs.nixlore.dev>
References: <195934@nixpkgs.nixlore.dev> <195934.rc995493689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195934#discussion_r995519937
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftools/default.nix b/pkgs/os-specific/linux/bpftools/default.nix
> @@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-xDalSMcxLOb8WjRyy+rYle749ShB++fHH9jki9/isLo=";
>    };
>  
> +  patches = [ ./strip-binary-name.patch ];

I'm avoiding mailing-list like that, as it's difficult to follow just selected topics.  But I opened a GitHub issue at least, as they seem to react in there, too.
