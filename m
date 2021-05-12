From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djangorestframework-jwt: fix build error
Date: Wed, 12 May 2021 08:06:27 +0000
Message-ID: <120957.c839558603@nixpkgs.nixlore.dev>
In-Reply-To: <120957@nixpkgs.nixlore.dev>
References: <120957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120957#issuecomment-839558603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that fork a drop-in replacement?

According to https://github.com/jpadilla/django-rest-framework-jwt/issues/484, it is.
But if you're looking for a better alternative, they suggest https://github.com/jazzband/django-rest-framework-simplejwt.

Closing this PR in favor of https://github.com/NixOS/nixpkgs/pull/121825.
