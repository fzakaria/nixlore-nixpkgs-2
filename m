From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 13 Sep 2025 14:23:16 +0000
Message-ID: <260006.c3288453831@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-3288453831
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can we get an update on this?

unfortunately i don't _think_ anyone is interested in stepping up to take over this PR

> it seems great compared to the old one

thanks! i'm so glad you like it

> PS:
> `prosodyctl_service_warnings = mkDefault false;`
> This should probably be included in the default settings, since the module uses prosodyctl start. A warning is printed on startup if this is not set.

maybe we should manage this outside of nixpkgs under a separate option namespace so it is easy to include? as much as i would love to see this in upstream it just looks like no one can push this the final mile :|
