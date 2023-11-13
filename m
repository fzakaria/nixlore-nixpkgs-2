From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neothesia: init at unstable-2024-07-21
Date: Mon, 13 Nov 2023 01:23:59 +0000
Message-ID: <256882.rc1390545219@nixpkgs.nixlore.dev>
In-Reply-To: <256882.patch.a01c4dabc9ef@nixpkgs.nixlore.dev>
References: <256882@nixpkgs.nixlore.dev> <256882.patch.a01c4dabc9ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256882#discussion_r1390545219
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/neothesia/default.nix b/pkgs/applications/audio/neothesia/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +      Neothesia is a GUI program which can play MIDI files, visualising the notes on a piano it plays for you or which you play with MIDI input. Before the notes are played, they fly towars the piano.
> +
> +      It plays the notes through the sound output too. The default instrument sound can be changed by loading SoundFont files.
> +
> +      Neothesia may help you to learn how to play on the piano.
> +    '');
> +    homepage = "https://github.com/PolyMeilex/Neothesia";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```

We prefer either `gpl3Plus` if the project is explicit later versions of GPL can apply or `gpl3Only` when they do not. This case seems to be `gpl3Only`
