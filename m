From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Sat, 28 Jan 2023 20:08:03 +0000
Message-ID: <208549.rc1089803862@nixpkgs.nixlore.dev>
In-Reply-To: <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev> <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#discussion_r1089803862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -63,7 +64,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.craftos-pc.cc";
>      license = with licenses; [ mit free ];
>      platforms = platforms.linux;
> -    maintainers = [ maintainers.siraben ];
> +    maintainers = [ maintainers.siraben maintainers.tomodachi94 ];

```suggestion
    maintainers = with maintainers; [ siraben tomodachi94 ];
```
