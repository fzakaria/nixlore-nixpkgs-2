From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudlog: 2.4.9 -> 2.4.10
Date: Sun, 08 Oct 2023 04:10:08 +0000
Message-ID: <259678.rc1349619231@nixpkgs.nixlore.dev>
In-Reply-To: <259678.patch.a7c2802e8295@nixpkgs.nixlore.dev>
References: <259678@nixpkgs.nixlore.dev> <259678.patch.a7c2802e8295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259678#discussion_r1349619231
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cloudlog/default.nix b/pkgs/applications/radio/cloudlog/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "2.4.10";
>  
>    src = fetchFromGitHub {
>      owner = "magicbug";
>      repo = "Cloudlog";
>      rev = version;
> -    sha256 = "sha256-sygkddnSou1U2ZEwNhKvHCkFEl91pYSYOjbKPLqgGj4=";
> +    sha256 = "sha256-Hj/Qtx9g73H3eKPQgQE+nRqjG344IbxzRX1y/iPgJAc=";

non-blocking
```suggestion
    hash = "sha256-Hj/Qtx9g73H3eKPQgQE+nRqjG344IbxzRX1y/iPgJAc=";
```
