From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] consul: rewrite nixos module
Date: Mon, 28 Dec 2020 23:07:47 +0000
Message-ID: <107798.c751891266@nixpkgs.nixlore.dev>
In-Reply-To: <107798@nixpkgs.nixlore.dev>
References: <107798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107798#issuecomment-751891266
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also wondering if it makes sense to keep the old module for 1 release, _in addition_ to the new module proposed here (e.g. keep the old one as `services.consul_deprecated` or so), so that people who use this in production servers have an easier migration path.

Since NixOS is so flexible I don't think there is any value in that. You can just import the module from `20.09` and continue with that.
