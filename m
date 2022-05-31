From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Tue, 31 May 2022 22:54:05 +0000
Message-ID: <172376.rc886188757@nixpkgs.nixlore.dev>
In-Reply-To: <172376.patch.992de37b544c@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev> <172376.patch.992de37b544c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#discussion_r886188757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
> @@ -120,6 +121,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://spidermonkey.dev/";
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ lostnet ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.unix;
```
