From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/doc: convert Chapter 49, 50, 51, 52, 53, 54 to CommonMark
Date: Sat, 03 Jul 2021 17:09:55 +0000
Message-ID: <129083.rc663387198@nixpkgs.nixlore.dev>
In-Reply-To: <129083.rc663364507@nixpkgs.nixlore.dev>
References: <129083@nixpkgs.nixlore.dev> <129083.rc663364507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129083#discussion_r663387198
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/service-mgmt.chapter.md b/nixos/doc/manual/administration/service-mgmt.chapter.md
> @@ -0,0 +1,121 @@
> [...]
> +Nixpkgs\' [ `nixos/modules/` directory
> +](https://github.com/NixOS/nixpkgs/tree/master/nixos/modules). In case
> +the service is simple enough, the above method should work, and start
> +the service on boot.
> +
> +*User* systemd services on the other hand, should be treated
> +differently. Given a package that has a systemd unit file at
> +`#pkg-out#/lib/systemd/user/`, using [](#opt-systemd.packages) will

UPD: It seems that accrding to #129121 , both `[](#opt-systemd.packages)` and `[systemd.packages](options.html#opt-systemd.packages)` produce the same result but the former one is preferred. I will do another push tomorrow.
