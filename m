From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Sat, 12 Jun 2021 15:20:17 +0000
Message-ID: <126599.rc650403430@nixpkgs.nixlore.dev>
In-Reply-To: <126599.patch.ac708275242e@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev> <126599.patch.ac708275242e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#discussion_r650403430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/opl3bankeditor/common.nix b/pkgs/tools/audio/opl3bankeditor/common.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ++ rtmidi.nativeBuildInputs;
> +
> +  buildInputs = [
> +    qtbase
> +    qwt
> +  ]
> +  ++ rtaudio.buildInputs
> +  ++ rtmidi.buildInputs;

```suggestion
  ] ++ rtaudio.nativeBuildInputs
  ++ rtmidi.nativeBuildInputs;

  buildInputs = [
    qtbase
    qwt
  ] ++ rtaudio.buildInputs
  ++ rtmidi.buildInputs;
```
