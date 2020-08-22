From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] streamlink-twitch-gui-bin: init at 1.10.0
Date: Sat, 22 Aug 2020 14:22:53 +0000
Message-ID: <89282.rc475095863@nixpkgs.nixlore.dev>
In-Reply-To: <89282.patch.cf1a51ceefd0@nixpkgs.nixlore.dev>
References: <89282@nixpkgs.nixlore.dev> <89282.patch.cf1a51ceefd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89282#discussion_r475095863
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
> @@ -0,0 +1,100 @@
> [...]
> +    genericName = meta.description;
> +    categories = "AudioVideo;Network;";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Twitch.tv browser for Streamlink";
> +    longDescription = "Browse Twitch.tv and watch streams in your videoplayer of choice";
> +    homepage = https://streamlink.github.io/streamlink-twitch-gui/;

```suggestion
    homepage = "https://streamlink.github.io/streamlink-twitch-gui/";
```
