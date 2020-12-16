From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildLayeredImage has surprising behaviour wrt. symlink paths on different backends
Date: Wed, 16 Dec 2020 11:43:53 +0000
Message-ID: <107021.c746159873@nixpkgs.nixlore.dev>
In-Reply-To: <107021@nixpkgs.nixlore.dev>
References: <107021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107021#issuecomment-746159873
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> docker.. sounds like an upstream issue, no?

Yes, I tend to agree, both backends should behave the same, but I'm afraid "overlay" is the de facto standard, so the functioning version is probably the buggy one. I may report this upstream, but it's at least surprising that `buildLayeredImage` can produce unpullable images (never happened to me before!) :grinning: 

> What happens if you do the equivalent in a Dockerfile?

Uh, that would require a working memory on how to make Dockerfiles... Stand by. :stuck_out_tongue:
