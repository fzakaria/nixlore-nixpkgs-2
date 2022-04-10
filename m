From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 07:17:37 +0000
Message-ID: <168089.rc846728854@nixpkgs.nixlore.dev>
In-Reply-To: <168089.patch.7f18336a7b96@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.patch.7f18336a7b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846728854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyttsx3/default.nix b/pkgs/development/python-modules/pyttsx3/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    dist = "py3";
> +    python = "py3";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Text to Speech (TTS) library for Python 2 and 3. Works without internet connection or delay. Supports multiple TTS engines, including Sapi5, nsss, and espeak.";

This is probably too unweildly, I would use something like “Text to Speech library for Python”. Or “Offline Text To Speech synthesis for Python”, which they use on their GitHub. We can always put the rest into `longDescription`.
