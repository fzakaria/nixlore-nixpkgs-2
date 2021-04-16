From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: add http listener for uwsgi
Date: Fri, 16 Apr 2021 10:14:37 +0000
Message-ID: <119503.c821073081@nixpkgs.nixlore.dev>
In-Reply-To: <119503@nixpkgs.nixlore.dev>
References: <119503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119503#issuecomment-821073081
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Difficult for me to test this with my setup since I'm not using the
serve option, but the diff LGTM so I'm happy for you to merge if it
works for you.

> Also should we get rid of the socket now and use the http listener for
> everything, or keep both?

I think we should keep both and use the socket where possible for
simplicity and (presumably) reduced overhead.
