From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-rest-swagger: init at 2.2.0
Date: Wed, 07 Jun 2023 04:58:51 +0000
Message-ID: <230886.c1579890367@nixpkgs.nixlore.dev>
In-Reply-To: <230886@nixpkgs.nixlore.dev>
References: <230886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230886#issuecomment-1579890367
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm doing so because downstream packages that I wish to use still depend on it. I can try to convince those projects to move to a supported/maintained alternative, but that is a whole other story.

Nixpkgs isn't a place for explicitly unmaintained software and `django-rest-swagger` has been deprecated since 2019.
I suggest that you package this somewhere externally if you need to use it.
