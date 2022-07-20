From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 20:17:08 +0000
Message-ID: <182015.rc926017304@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc925998131@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc925998131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r926017304
X-GitHub-Login: K900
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

According to some random data I just collected, it's all over the place.
