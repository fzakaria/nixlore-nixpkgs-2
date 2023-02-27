From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: init at 0.1.7
Date: Mon, 27 Feb 2023 00:37:54 +0000
Message-ID: <218509.rc1118185238@nixpkgs.nixlore.dev>
In-Reply-To: <218509.patch.d2b3adf3bc07@nixpkgs.nixlore.dev>
References: <218509@nixpkgs.nixlore.dev> <218509.patch.d2b3adf3bc07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218509#discussion_r1118185238
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      software developers, penetration testers, hackers, students or whoever has
> +      to collect and organize notes in a clean way. Although kb is mainly
> +      targeted on text-based note collection, it supports non-text files as well
> +      (e.g., images, pdf, videos and others).
> +    '';
> +    homepage = "https://github.com/gnebbia/kb";
> +    license = licenses.gpl3;
> +    platforms = platforms.all;

we can use `buildPythonApplication`'s default

```suggestion
```
