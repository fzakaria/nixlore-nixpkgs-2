From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Sun, 21 Jan 2024 16:42:43 +0000
Message-ID: <256946.rc1460984950@nixpkgs.nixlore.dev>
In-Reply-To: <256946.rc1460893809@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.rc1460893809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1460984950
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +, textToSpeechSupport ? false
> +, qtspeech
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "actiona";
> +  version = "unstable-2022-05-28";

Updated to a non-unstable tag
