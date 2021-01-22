From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Fri, 22 Jan 2021 21:52:24 +0000
Message-ID: <110270.c765705387@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#issuecomment-765705387
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because nginx is the most popular webserver.

Well I like nginx as well :) And I understand that we may want to have a module with an nginx config for cgit. But what's wrong with adding its own module in its own namespace (the same is done for e.g. `services.nextcloud` and a few other things that mostly need nginx and some kind of backend behind that).

That said I've just seen that there seems to be a module in the httpd "namespace" already, so I'm actually wondering why this was added in the first place :smile:
