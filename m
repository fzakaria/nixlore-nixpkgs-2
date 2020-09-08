From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebot: init at 4.9.1
Date: Tue, 08 Sep 2020 13:52:43 +0000
Message-ID: <97298.rc484937877@nixpkgs.nixlore.dev>
In-Reply-To: <97298.patch.b1423ee641f1@nixpkgs.nixlore.dev>
References: <97298@nixpkgs.nixlore.dev> <97298.patch.b1423ee641f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97298#discussion_r484937877
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/filebot/default.nix b/pkgs/applications/video/filebot/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "The ultimate TV and Movie Renamer";
> +    longDescription = ''
> +      FileBot is the ultimate tool for organizing and renaming your Movies, TV
> +      Shows and Anime as well as fetching subtitles and artwork. It's smart and
> +      just works.
> +    '';
> +    homepage = https://filebot.net;

```suggestion
    homepage = "https://filebot.net";
```
Also add a ``meta.changelog`` if it exists, please!
