From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Tue, 19 Apr 2022 20:34:14 +0000
Message-ID: <158486.rc853463718@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r853463718
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/template.nix b/pkgs/applications/virtualization/singularity/template.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +  configureFlags = [
> +    "--localstatedir=/var"
> +  ]
> +  ++ lib.optional withoutSuid "--without-suid";
> +
> +  # Using `buildGoModule` instead of `buildGoPackage`,
> +  # We no longer need to `cd go/src/${goPackagePath}`

I guess out of the context of previous revisions this comment isn't going to be of much help anyway:)
