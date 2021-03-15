From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corrscope: init at 0.7.0
Date: Mon, 15 Mar 2021 11:36:28 +0000
Message-ID: <114221.rc594260780@nixpkgs.nixlore.dev>
In-Reply-To: <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
References: <114221@nixpkgs.nixlore.dev> <114221.patch.9d9603e3825b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114221#discussion_r594260780
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/corrscope/default.nix b/pkgs/applications/video/corrscope/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  preCheck = "export HOME=$TEMP";
> +
> +  meta = with lib; {
> +    description = "Render wave files into oscilloscope views, featuring advanced correlation-based triggering algorithm";
> +    longDescription = ''
> +      Corrscope renders oscilloscope views of WAV files recorded from chiptune (game music from retro sound chips).
> +
> +      Corrscope uses "waveform correlation" to track complex waves (including SNES and Sega Genesis/FM synthesis) which jump around on other oscilloscope programs.

Consider manually wrapping these lines to fit within ~100 chars (including whitespace) per line.
