From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_taggit: add djangorestframework
Date: Fri, 01 Oct 2021 18:30:35 +0000
Message-ID: <140182.c932461256@nixpkgs.nixlore.dev>
In-Reply-To: <140182@nixpkgs.nixlore.dev>
References: <140182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140182#issuecomment-932461256
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build log produced by nixpkgs-review is [here](https://gist.github.com/applePrincess/b2fa35636f832aa6268bc0188d60124f).

From the highlight of the log, I can see that python3.9 is used to build django_taggit for python3.8. I don't know why.

> FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/cnpc62vscbqx2j3fbqirp9l3n9k6jlbx-python3.8-django-taggit-1.5.1/lib/python3.9/site-packages/taggit/locale'
