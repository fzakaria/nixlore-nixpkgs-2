From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: clean up bin directory
Date: Tue, 05 Oct 2021 00:36:53 +0000
Message-ID: <140442.rc721806084@nixpkgs.nixlore.dev>
In-Reply-To: <140442.patch.746f9e72d8c6@nixpkgs.nixlore.dev>
References: <140442@nixpkgs.nixlore.dev> <140442.patch.746f9e72d8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140442#discussion_r721806084
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
> @@ -11,11 +11,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-gUjFFxzkHHhNMDAgFmmIAuEACSCn1YXuauvjGAkrK6k=";
>    };
>  
> +  buildInputs = [ makeWrapper ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
