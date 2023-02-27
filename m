From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kb: init at 0.1.7
Date: Mon, 27 Feb 2023 01:10:58 +0000
Message-ID: <218509.rc1118192801@nixpkgs.nixlore.dev>
In-Reply-To: <218509.rc1118184928@nixpkgs.nixlore.dev>
References: <218509@nixpkgs.nixlore.dev> <218509.rc1118184928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218509#discussion_r1118192801
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kb/default.nix b/pkgs/tools/misc/kb/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      can be considered a quick note collection and access tool oriented toward
> +      software developers, penetration testers, hackers, students or whoever has
> +      to collect and organize notes in a clean way. Although kb is mainly
> +      targeted on text-based note collection, it supports non-text files as well
> +      (e.g., images, pdf, videos and others).
> +    '';
> +    homepage = "https://github.com/gnebbia/kb";
> +    license = licenses.gpl3;

For clarification: `gpl3` is deprecated. Packages need to either be `gpl3Only` or `gpl3Plus`.
