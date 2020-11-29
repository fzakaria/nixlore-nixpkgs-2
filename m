From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatmp3: init at 3.8
Date: Sun, 29 Nov 2020 00:58:31 +0000
Message-ID: <92296.rc532125661@nixpkgs.nixlore.dev>
In-Reply-To: <92296.patch.6329518af371@nixpkgs.nixlore.dev>
References: <92296@nixpkgs.nixlore.dev> <92296.patch.6329518af371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92296#discussion_r532125661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/whatmp3/default.nix b/pkgs/applications/audio/whatmp3/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +        mp3gain
> +        aacgain
> +        sox
> +      ]}"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "whatmp3 transcodes audio files and creates torrents for them";

```suggestion
    description = "Transcodes audio files and creates torrents of them";
```
