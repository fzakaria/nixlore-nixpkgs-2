From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Sat, 23 Jul 2022 21:00:22 +0000
Message-ID: <182015.rc928164676@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc928162105@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc928162105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r928164676
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/unclechu/MIDI-Trigger";
> +    description = "LV2 plugin which generates MIDI notes by detected audio signal peaks";
> +    maintainers = with maintainers; [ unclechu ];
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux ++ platforms.darwin;

Changed.
