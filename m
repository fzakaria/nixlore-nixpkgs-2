From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django_taggit: add djangorestframework
Date: Sat, 02 Oct 2021 16:19:59 +0000
Message-ID: <140182.c932778304@nixpkgs.nixlore.dev>
In-Reply-To: <140182@nixpkgs.nixlore.dev>
References: <140182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140182#issuecomment-932778304
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's always weirdness in a shell environment that has multiple versions of python, and that's what you typically get when running `nixpkgs-review` against a python package, so if you want to test it in the resulting shell, your best bet is to explicitly choose one or the other with e.g. `-p python38Packages.django_taggit`
