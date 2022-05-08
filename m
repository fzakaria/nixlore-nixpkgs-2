From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-awesome: 5.15.3 -> 6.1.1
Date: Sun, 08 May 2022 11:42:37 +0000
Message-ID: <170037.rc867478217@nixpkgs.nixlore.dev>
In-Reply-To: <170037.patch.3fd5f63834b6@nixpkgs.nixlore.dev>
References: <170037@nixpkgs.nixlore.dev> <170037.patch.3fd5f63834b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170037#discussion_r867478217
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/font-awesome/default.nix b/pkgs/data/fonts/font-awesome/default.nix
> @@ -42,4 +43,9 @@ in {
>      version = "5.15.3";
>      sha256 = "sha256-EDxk/yO3nMmtM/ytrAEgPYSBbep3rA3NrKkiqf3OsU0=";
>    };
> +  v6 = font-awesome {
> +    version = "6.1.1";
> +    sha256 = "sha256-BjK1PJQFWtKDvfQ2Vh7BoOPqYucyvOG+2Pu/Kh+JpAA";
> +    rev = "28e297f07af26f148c15e6cbbd12cea3027371d3";

Since upstream tags release maybe we don't need to specify this? :thinking: 

```suggestion
```
