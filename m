From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Wed, 08 Mar 2023 21:23:54 +0000
Message-ID: <217532.rc1130037641@nixpkgs.nixlore.dev>
In-Reply-To: <217532.rc1129326039@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.rc1129326039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1130037641
X-GitHub-Login: FaustXVI
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manim-voiceover/default.nix b/pkgs/development/python-modules/manim-voiceover/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  propagatedBuildInputs = [
> +    manim
> +    mutagen
> +    pydub
> +    humanhash3
> +    sox
> +    python-dotenv
> +    pip

I removed it and it still build, so I assume no.
I just took what was in the dependency file of the project.
