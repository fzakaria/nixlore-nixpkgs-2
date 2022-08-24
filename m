From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmlive: init at unstable-2022-06-05
Date: Wed, 24 Aug 2022 23:37:49 +0000
Message-ID: <186398.rc954382024@nixpkgs.nixlore.dev>
In-Reply-To: <186398.patch.8acd2a6a6c58@nixpkgs.nixlore.dev>
References: <186398@nixpkgs.nixlore.dev> <186398.patch.8acd2a6a6c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186398#discussion_r954382024
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dmlive/default.nix b/pkgs/applications/video/dmlive/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/dmlive" --prefix PATH : "${lib.makeBinPath [ mpv ffmpeg ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tools to play live stream with danmaku";

```suggestion
    description = "A tool to play and record videos or live streams with danmaku";
```
