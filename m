From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs-vault: 2.17.1 -> 2.18.1b
Date: Tue, 09 Feb 2021 09:48:34 +0000
Message-ID: <112471.rc572738014@nixpkgs.nixlore.dev>
In-Reply-To: <112471.patch.bc71f6406c9f@nixpkgs.nixlore.dev>
References: <112471@nixpkgs.nixlore.dev> <112471.patch.bc71f6406c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112471#discussion_r572738014
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden_rs/vault.nix b/pkgs/tools/security/bitwarden_rs/vault.nix
> @@ -23,6 +23,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/dani-garcia/bw_web_builds";
>      platforms = platforms.all;
>      license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
