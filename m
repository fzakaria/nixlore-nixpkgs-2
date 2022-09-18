From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grb unstable init, vul 2020-02-15 -> 2022-07-02
Date: Sun, 18 Sep 2022 02:02:14 +0000
Message-ID: <189873.rc973648698@nixpkgs.nixlore.dev>
In-Reply-To: <189873.patch.9fc93d921b32@nixpkgs.nixlore.dev>
References: <189873@nixpkgs.nixlore.dev> <189873.patch.9fc93d921b32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189873#discussion_r973648698
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15186,13 +15186,18 @@
> [...]
> +    email = "christina@cafkafk.com";
>      matrix = "@cafkafk:matrix.cafkafk.com";
>      name = "Christina Sørensen";
>      github = "cafkafk";
>      githubId = 89321978;
> -    keys = [{
> +    keys = [
> +    {

```suggestion
    keys = [{
```
