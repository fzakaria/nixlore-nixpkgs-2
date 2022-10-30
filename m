From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Sun, 30 Oct 2022 12:10:40 +0000
Message-ID: <197185.rc1008843388@nixpkgs.nixlore.dev>
In-Reply-To: <197185.rc1008681545@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.rc1008681545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1008843388
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/oni2/default.nix b/pkgs/applications/editors/oni2/default.nix
> @@ -11,6 +11,6 @@ in mkOni2 rec {
>    version = "0.5.7";
>    rev = "v${version}";
>    sha256 = "NlN0Ntdwtx5XLjd1ltUzv/bjmJQR5eyRqtmicppP6YU=";
> -  fetchDepsSha256 = "k7G6jPJfxCCSuSucPfiXljCVJhmjl/BxWMCEjv2tfhA=";
> +  fetchDepsSha256 = "jtPRgAFyoy2ILPQyHVVIzX2DZj30K6xnJei1P4SMtBc=";

It think that hash mismatch might be unrelated to this change and the issue might be that the package is non-deterministic.
