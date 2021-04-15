From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: add http listener for uwsgi
Date: Thu, 15 Apr 2021 11:09:06 +0000
Message-ID: <119503.c820339973@nixpkgs.nixlore.dev>
In-Reply-To: <119503@nixpkgs.nixlore.dev>
References: <119503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119503#issuecomment-820339973
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay, sure, if we can do it in uwsgi directly that would be even
> better! I will try to build that, but I have no idea about uwsgi and I
> think the services.mailman module doesn't use services.uwsgi.

services.uwsgi is a very (sometimes unpleasantly) thin wrapper around
the uWSGI config file, so it should be very similar. :)
