From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Thu, 04 Mar 2021 20:16:27 +0000
Message-ID: <113958.c790910678@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#issuecomment-790910678
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@beardhatcode the module now sets apc.enable_cli if apcu caching is enabled.

Given that the extension issue is now fixed on master, I'll wait for ofborg and merge then.
