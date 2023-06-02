From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: rename "enableSystemd" to "withSystemd"
Date: Fri, 02 Jun 2023 22:58:14 +0000
Message-ID: <234463.c1574413808@nixpkgs.nixlore.dev>
In-Reply-To: <234463@nixpkgs.nixlore.dev>
References: <234463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234463#issuecomment-1574413808
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this in principle but I am not sure which direction is the proper one.

> Naming convention Support seems to be more popular than enable in
> general, in case of systemd -- 59 to 34 as far as "git grep" concerned, so it
> makes sense to unify flags under already dominant convention.

What about other flags? Just make sure `enable*` arguments are not more common overall and moving in this direction does not cause more disunity.
