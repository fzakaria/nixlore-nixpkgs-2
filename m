From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: fix show-ip command to support IPv6 addresses
Date: Mon, 01 Feb 2021 09:42:56 +0000
Message-ID: <111530.c770721639@nixpkgs.nixlore.dev>
In-Reply-To: <111530@nixpkgs.nixlore.dev>
References: <111530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111530#issuecomment-770721639
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use imperative contains (i.e. `nixos-container create`) or declarative containers (`containers.foobar` in `<nixos-config>`)?

Also IIRC `LOCAL_ADDRESS6` is used (by the declarative module at least) to assign an IPv6 address to a container, so this change seems confusing to me.
