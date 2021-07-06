From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdl: patch bug
Date: Tue, 06 Jul 2021 18:50:01 +0000
Message-ID: <129470.rc664800818@nixpkgs.nixlore.dev>
In-Reply-To: <129470.patch.2327acd1d037@nixpkgs.nixlore.dev>
References: <129470@nixpkgs.nixlore.dev> <129470.patch.2327acd1d037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129470#discussion_r664800818
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytmdl/default.nix b/pkgs/tools/misc/ytmdl/default.nix
> @@ -15,6 +16,15 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "1jpd5zhqg2m9vjjjw4mgzb594q1v1pq1yl65py6kw42bq9w5yl5p";
>    };
>  
> +  patches = [
> +    # Fixes ytmdl#188 and is only needed until the next major release after 2021.06.26

Please include a link to the upstream issue
```suggestion
    # Fixes https://github.com/deepjyoti30/ytmdl/issues/188
    # Only needed until the next major release after 2021.06.26
```
