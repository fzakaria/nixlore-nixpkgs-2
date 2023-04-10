From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: fixes and mark broken
Date: Mon, 10 Apr 2023 19:53:17 +0000
Message-ID: <225589.rc1162034311@nixpkgs.nixlore.dev>
In-Reply-To: <225589.patch.256b5d26b548@nixpkgs.nixlore.dev>
References: <225589@nixpkgs.nixlore.dev> <225589.patch.256b5d26b548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225589#discussion_r1162034311
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/deps.toml b/pkgs/development/compilers/chicken/5/deps.toml
> @@ -70,7 +70,7 @@ synopsis = "SRFI-69-like library for alists"
>  version = "0.3.0"
>  
>  [allegro]
> -dependencies = []
> +dependencies = ["foreigners"]

Are these changes also generated?
