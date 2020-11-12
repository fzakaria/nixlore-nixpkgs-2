From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea cannot use Postfix sendmail
Date: Thu, 12 Nov 2020 13:00:51 +0000
Message-ID: <103446.c726063121@nixpkgs.nixlore.dev>
In-Reply-To: <103446@nixpkgs.nixlore.dev>
References: <103446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103446#issuecomment-726063121
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think this is bound to happen as long as we keep on setting these
hardening directives locally in NixOS.

I think this kind of matter should directly PRd and discussed upstream:
https://github.com/go-gitea/gitea/blob/master/contrib/systemd/gitea.service

It's easy to overlook a niche use case, especially when you're not
familiar with the software codebase. The devs are in a better position
to dictate what kind of hardening can be performed than we are.
