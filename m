From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 03 Aug 2022 14:17:43 +0000
Message-ID: <162484.rc936723726@nixpkgs.nixlore.dev>
In-Reply-To: <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.patch.a4d72ad6289a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r936723726
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
> @@ -776,6 +776,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>    sudo mkdir /var/lib/redis-peertube
>    sudo cp /var/lib/redis/dump.rdb /var/lib/redis-peertube/dump.rdb
>    ```
> +- Added the `keter` NixOS module. Keter is an apploader, it Binds to the main port (usually port 80) and reverse proxies requests to your application based on virtual hostnames. It provides graceful redeployment support, by launching a second copy of your application, performing a health check, and then switching reverse proxying to the new process.

Look around at [all of these](https://github.com/NixOS/nixpkgs/blob/ad8276cd21c9ef01e07e299ab20337722db5195a/nixos/doc/manual/release-notes/rl-2205.section.md#new-services-sec-release-2205-new-services). They're short, try to make your sentence smaller. (Drop the details)
