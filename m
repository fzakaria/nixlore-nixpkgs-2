From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 08 Jun 2022 20:07:38 +0000
Message-ID: <162484.rc892814910@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r892814910
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -776,6 +776,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>    sudo mkdir /var/lib/redis-peertube
>    sudo cp /var/lib/redis/dump.rdb /var/lib/redis-peertube/dump.rdb
>    ```
> +- Added the `keter` NixOS module. This makes working with keter a lot easier for NixOS and Nix deployments.

```suggestion
- Added the `keter` NixOS module. <mention what keter does in an easy to understand way for someone who hasn't heard of it>
```
