From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailnag: enable to configure plugins
Date: Fri, 14 Aug 2020 21:37:02 +0000
Message-ID: <94202.c674282601@nixpkgs.nixlore.dev>
In-Reply-To: <94202@nixpkgs.nixlore.dev>
References: <94202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94202#issuecomment-674282601
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it'll be best to do take care of this now - The last push makes it possible to override the set of available plugins.

or maybe do something like: `mailnag.withPlugins(ps: with ps; [ goa ] )` similar to `python.withPackages`
