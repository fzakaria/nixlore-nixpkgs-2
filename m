From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change all packages from "name" to "pname"+"version", remove all uses of meta.version and meta.tag
Date: Tue, 17 Nov 2020 18:29:58 +0000
Message-ID: <103997.c729118738@nixpkgs.nixlore.dev>
In-Reply-To: <103997@nixpkgs.nixlore.dev>
References: <103997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103997#issuecomment-729118738
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Migrating to pname/version is a bit premature (and not super useful) given that Nix doesn't actually support these attributes.

@edolstra I don't understand, 13000 packages already use `pname` + `version`.

Are we talking about something else?

Or do you mean that we don't gain additional features yet?
