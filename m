From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Mon, 23 May 2022 10:05:42 +0000
Message-ID: <120479.rc879273515@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc878874892@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc878874892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r879273515
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srt/default.nix b/pkgs/development/python-modules/srt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pythonImportsCheck = [ "srt" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cdown/srt";
> +    description = "Python library for working with SRT files";
> +    longDescription = ''
> +      srt is a tiny but featureful Python library for parsing, modifying, and composing SRT files.
> +    '';

Okay, everything should be fixed now. Thx a lot for your answers to my questions!
