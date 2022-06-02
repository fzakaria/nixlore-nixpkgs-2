From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Thu, 02 Jun 2022 11:29:33 +0000
Message-ID: <172376.c1144756388@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1144756388
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix depends --derivation`. It's through polkit. Which hopefully we'll just transition to `duktape`, once they have a release with support for that out. Although the next release will also have support for `spidermonkey_91` iirc. In general, we're trying to get rid of 78, see #157874.
