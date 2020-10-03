From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wally-cli: bump to 2.0.0
Date: Sat, 03 Oct 2020 08:40:09 +0000
Message-ID: <99405.rc499129192@nixpkgs.nixlore.dev>
In-Reply-To: <99405.patch.aba8b0799eef@nixpkgs.nixlore.dev>
References: <99405@nixpkgs.nixlore.dev> <99405.patch.aba8b0799eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99405#discussion_r499129192
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wally-cli/default.nix b/pkgs/development/tools/wally-cli/default.nix
> @@ -1,28 +1,28 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "zsa";
> -    repo = "wally";
> -    rev = "68960e452ee0f6c7142f5008d4b1cdc6284d3de7";
> -    sha256 = "122m5v7s5wqlshyk2salmd848lqs4rrz54d2ap11ay61kijm0bs2";
> +    repo = "wally-cli";
> +    rev = version;

So to me it makes sense to set the tag properly without having the platform in the version.

```suggestion
    rev = "${version}-linux";
```
