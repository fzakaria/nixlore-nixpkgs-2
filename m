From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Tue, 27 Sep 2022 23:22:03 +0000
Message-ID: <193081.rc981805780@nixpkgs.nixlore.dev>
In-Reply-To: <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev> <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#discussion_r981805780
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/portableservice.section.md b/doc/builders/images/portableservice.section.md
> @@ -0,0 +1,64 @@
> [...]
> +dependencies of the two derivations in the `units` list.
> +`units` must be a list of derivations, and their names must be prefixed with the service name ("demo" in this case),
> +otherwise `systemd-portabled` will ignore them.
> +
> +> **_NOTE:_** The `.raw` file extension of the image is required by the portable services specification.
> +
> +Some other options available are:
> +- `description`, `homepage`: are added to the `/etc/os-release` in the image and are shown by the portable services tooling.

Please make the descriptions a paragraph under each list item and capitalize it. Otherwise it will display very densely. You can omit the colon then, it doesn't add information.
