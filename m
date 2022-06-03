From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeowners: init at 0.4.0
Date: Fri, 03 Jun 2022 14:21:57 +0000
Message-ID: <176112.rc888992721@nixpkgs.nixlore.dev>
In-Reply-To: <176112.patch.9e9289f506ee@nixpkgs.nixlore.dev>
References: <176112@nixpkgs.nixlore.dev> <176112.patch.9e9289f506ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176112#discussion_r888992721
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/codeowners/default.nix b/pkgs/development/tools/codeowners/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  vendorSha256 = "sha256-no1x+g5MThhWw4eTfP33zoY8TyUtkt60FKsV2hTnYUU=";
> +
> +  meta = with lib; {
> +    description = "A CLI and Go library for Github's CODEOWNERS file";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ yorickvp ];
> +    inherit (src.meta) homepage;

Much easier to have the actual URL. Otherwise it requires extra effort for people reviewing updates in the futures to get to upstream's website. 

```suggestion
    homepage = "https://github.com/hmarr/codeowners";
```
