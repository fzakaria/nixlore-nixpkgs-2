From: "FaustXVI" <FaustXVI@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] python310Packages.manim-voiceover 0.3.0
Date: Sun, 19 Mar 2023 21:12:31 +0000
Message-ID: <217532.rc1141469435@nixpkgs.nixlore.dev>
In-Reply-To: <217532.rc1129326039@nixpkgs.nixlore.dev>
References: <217532@nixpkgs.nixlore.dev> <217532.rc1129326039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217532#discussion_r1141469435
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

I put it back because it build but doesn't run properly.
