From: "keksbg" <keksbg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Mon, 01 Aug 2022 23:45:53 +0000
Message-ID: <181723.rc934997856@nixpkgs.nixlore.dev>
In-Reply-To: <181723.rc933913728@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev> <181723.rc933913728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#discussion_r934997856
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    owner = "mhx";
> +    repo = "dwarfs";
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-bGJkgcq8JxueRTX08QpJv1A0O5wXbiIgUY7BrY0Ln/M=";
> +  };
> +
> +  # Needs tagged git repo for generating some files

> > and maybe you should've nagged me to prefer that to the git repository method
> 
> Not sure if that was intended to be a dig or not (if so: ouch, but fair), but yeah, I agree. Again, sorry about that.

No, no, didn't mean it as a dig. More so as just "tell my stubborn ass to do the better thing"



> Also instead of manually splitting we should use lib.versions.major etc.

I'll do that in the morning.
