From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: document what `scriptArgs` is for
Date: Fri, 23 Dec 2022 11:06:42 +0000
Message-ID: <207268.c1363856217@nixpkgs.nixlore.dev>
In-Reply-To: <207268@nixpkgs.nixlore.dev>
References: <207268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207268#issuecomment-1363856217
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that would require changing the manpage syntax to something like `[systemd.unit(5)]`, unless i'm misunderstanding?

not necessarily. once we actually render from markdown to html/manpages/… directly each renderer can process the manpage tag as appropriate, the default being "the traditional text representation" and the html renderer overriding that to wrap it in a link.

> But then other documents would have to append the footer everywhere

was thinking about *only* option docs for that suggestion. if the manpage maps are json the option docs build process could load them and set them as a default map for eg `documentation.nixos.options.manpageLinks`, which would be formatted and appended to the markdown document before rendering. but that's all a long way out anyway :(
