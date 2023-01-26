From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Thu, 26 Jan 2023 20:44:35 +0000
Message-ID: <208549.c1405627290@nixpkgs.nixlore.dev>
In-Reply-To: <208549@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#issuecomment-1405627290
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also putting this out there: I'm going to try making CraftOS-PC plugins installable via Nix. We can do that by putting the files into `/usr/share/craftos/plugins`.

Since there's only about 10-15 plugins in existence (including the ones in the [official repository](https://github.com/MCJack123/craftos2-plugins)), I think we should manage the `nix` files manually.

How exactly do I get started with this?

Edit: As far as versioning, I think we should just use the last updated date *a la* `vimPlugins` unless the (non-official) plugins have their own versioning scheme.
