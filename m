From: "maaslalani" <maaslalani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slides: 0.4.0 -> 0.4.1
Date: Sat, 10 Jul 2021 21:50:44 +0000
Message-ID: <129892.rc667389006@nixpkgs.nixlore.dev>
In-Reply-To: <129892.patch.08ed62143f16@nixpkgs.nixlore.dev>
References: <129892@nixpkgs.nixlore.dev> <129892.patch.08ed62143f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129892#discussion_r667389006
X-GitHub-Login: maaslalani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slides/default.nix b/pkgs/applications/misc/slides/default.nix
> @@ -1,22 +1,21 @@
> [...]
>    };
>  
>    checkInputs = [
>      bash
>      go
>      python3
>      ruby
> -    sd

This test dependency was removed in https://github.com/maaslalani/slides/commit/de9baaf976a851282babd94242b292bae20c65a2
