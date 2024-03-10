From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud25Packages.apps.recognize: init at 3.3.6
Date: Sun, 10 Mar 2024 00:34:14 +0000
Message-ID: <211631.c1987024605@nixpkgs.nixlore.dev>
In-Reply-To: <211631@nixpkgs.nixlore.dev>
References: <211631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211631#issuecomment-1987024605
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 has your config changed since then? I'm having the same issue with PATH not updating, even when overriding `services.phpfpm.pools.nextcloud.phpEnv.PATH`, which just seems ... really weird to me. I don't know <del>much</del> anything about Nextcloud's architecture, but to me this would seem to suggest that apps run as a different process entirely?
