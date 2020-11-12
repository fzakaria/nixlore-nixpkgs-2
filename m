From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea cannot use Postfix sendmail
Date: Thu, 12 Nov 2020 16:08:41 +0000
Message-ID: <103446.c726174768@nixpkgs.nixlore.dev>
In-Reply-To: <103446@nixpkgs.nixlore.dev>
References: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-726174768
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thought: Very often we can get away with `DynamicUser=true` these days while many of the upstream units still think they need a dedicated user, custom filesystem paths, maybe groups and they might only ever have tested it with e.g. Debian.
