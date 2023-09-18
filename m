From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: use ozone-platform-hint=auto
Date: Mon, 18 Sep 2023 13:47:26 +0000
Message-ID: <255676.c1723451643@nixpkgs.nixlore.dev>
In-Reply-To: <255676@nixpkgs.nixlore.dev>
References: <255676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255676#issuecomment-1723451643
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if a user wants to run WebCord on xwayland instead previously you could just `NIXOS_OZONE_WL="0" webcord`

Nothing really changes, you can just open it like this: "webcord --ozone-platform=x11" and it runs with x11.
