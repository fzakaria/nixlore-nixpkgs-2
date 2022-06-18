From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Sat, 18 Jun 2022 20:46:06 +0000
Message-ID: <158486.rc901014335@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.71a89291ee06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r901014335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -0,0 +1,199 @@
> [...]
> +
> +      singularity-ce is from the fork of Sylabs Inc..
> +
> +      The GitHub repo hpcng/singularity now redirects to apptainer/apptainer
> +      and https://singularity.lbl.gov now redirects to https://apptainer.org/
> +
> +      Historical versions of the homepage (prior to the redirection)
> +      are preserved on the Wayback Machine of Internet Archive.

I don't think this is the right place for that little history journey.
