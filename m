From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Thu, 04 Mar 2021 10:15:43 +0000
Message-ID: <113958.c790501219@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#issuecomment-790501219
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also going to make an NC21 PR, but I noticed I needed to set `"apc.enable_cli" = "1";` in the phpSettings. Otherwise nextcloud goes out of memory if APC is enabled (like in @Vskilet case).

See docs: https://docs.nextcloud.com/server/21/admin_manual/configuration_server/caching_configuration.html#id1
