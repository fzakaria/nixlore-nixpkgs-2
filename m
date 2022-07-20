From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 20:07:00 +0000
Message-ID: <182015.rc926010175@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc925998131@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc925998131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r926010175
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mkdir -p -- "$out/lib/lv2"
> +    mv -- "$pname".lv2 "$out/lib/lv2"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/unclechu/MIDI-Trigger";
> +    description =
> +      "LV2 plugin which generates MIDI notes by detected audio signal peaks";

@K900 I don’t know. But I’ve been requested to apply `nixfmt` a couple of times in the past merge requests. So I just trust the defaults. `.editorconfig` doesn’t have `max_line_length` so I don’t think there is a standard :shrug: I’ll remove that like break then.
