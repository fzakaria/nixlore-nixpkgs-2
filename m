From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove end-of-life spidermonkey versions (78, 91, 102, 115, 128, 140)
Date: Wed, 07 Aug 2024 17:06:23 +0000
Message-ID: <157874.c2273928988@nixpkgs.nixlore.dev>
In-Reply-To: <157874@nixpkgs.nixlore.dev>
References: <157874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157874#issuecomment-2273928988
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/333028 packages `spidermonkey_128`. and to test [mozjs128 based GJS](https://gitlab.gnome.org/GNOME/gjs/-/merge_requests/936), `gjs.passthru.tests` [should build](https://github.com/NixOS/nixpkgs/runs/28473942125) on https://github.com/NixOS/nixpkgs/commit/7740a533663eccc5fb41c598e8e3bf6d532f0dfa.
