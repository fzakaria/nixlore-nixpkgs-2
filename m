From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Tue, 27 Sep 2022 23:24:11 +0000
Message-ID: <193081.rc981806985@nixpkgs.nixlore.dev>
In-Reply-To: <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev> <193081.patch.ee3721e16d1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#discussion_r981806985
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/portableservice.section.md b/doc/builders/images/portableservice.section.md
> @@ -0,0 +1,64 @@
> [...]
> +    { object = "${pkgs.php}/bin/php"; symlink = "/usr/bin/php"; }
> +  ];
> +```
> +to create these symlinks for legacy applications that assume them existing globally.
> +
> +Once the image is created, and deployed on a host in `/var/lib/portables/`, you can use it as:
> +```sh
> +# portablectl attach demo_1.0.raw

Does that have to be run as root? It will render as a comment right now. I suggest not adding prompts and describing in the text that root is required. Then the console input can be pasted verbatim.
