From: "jitwit" <jitwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chez-modules: Fix path to csv-site.
Date: Sun, 13 Sep 2020 19:57:23 +0000
Message-ID: <97927.c691717383@nixpkgs.nixlore.dev>
In-Reply-To: <97927@nixpkgs.nixlore.dev>
References: <97927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97927#issuecomment-691717383
X-GitHub-Login: jitwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yes, the `CHEZSCHEMELIBDIRS` environment variable ought to be set up automatically. I'm more familiar with guix, a nix `native-search-paths` equivalent is done through `setupHook`?
