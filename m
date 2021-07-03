From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/doc: convert Chapter 49, 50, 51, 52, 53, 54 to CommonMark
Date: Sat, 03 Jul 2021 13:17:36 +0000
Message-ID: <129083.rc663364507@nixpkgs.nixlore.dev>
In-Reply-To: <129083.patch.b69b26c1a11e@nixpkgs.nixlore.dev>
References: <129083@nixpkgs.nixlore.dev> <129083.patch.b69b26c1a11e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129083#discussion_r663364507
X-GitHub-Login: Mic92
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

Is link this correct?
