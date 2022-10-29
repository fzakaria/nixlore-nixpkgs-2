From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yarn2nix: Handle lockfile entries with multiple integrity hashes
Date: Sat, 29 Oct 2022 21:07:18 +0000
Message-ID: <197185.rc1008757859@nixpkgs.nixlore.dev>
In-Reply-To: <197185.rc1008681545@nixpkgs.nixlore.dev>
References: <197185@nixpkgs.nixlore.dev> <197185.rc1008681545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197185#discussion_r1008757859
X-GitHub-Login: Smona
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

Update: I created a copy of this branch and rebased it to master as of this comment. Then the build succeeds with the new hash. I guess nixpkgs-review works!

(i also accidentally synced this branch on my fork rather than master first, so force-pushed to undo that merge commit)
