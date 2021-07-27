From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tts: 0.1.2 -> 0.1.3
Date: Tue, 27 Jul 2021 09:35:35 +0000
Message-ID: <131598.rc677285126@nixpkgs.nixlore.dev>
In-Reply-To: <131598.rc677170497@nixpkgs.nixlore.dev>
References: <131598@nixpkgs.nixlore.dev> <131598.rc677170497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131598#discussion_r677285126
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
> @@ -11,25 +11,20 @@
> [...]
> +  version = "0.1.3";
>  
>    src = fetchFromGitHub {
>      owner = "coqui-ai";
>      repo = "TTS";
>      rev = "v${version}";
> -    sha256 = "1qgiaqn7iqxyf54qgnpmli69nw9s3gmi9qv874jsgycykc10hjg4";
> +    sha256 = "sha256-fl4nrBCznalzc8wu+30rgORID9TW7tvJikqik7TYjp4=";

Possibly, I'm not sure. Pushed an update.
