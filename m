From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-todo: 40.0 -> 40.1
Date: Wed, 01 Sep 2021 07:07:41 +0000
Message-ID: <127223.c909988117@nixpkgs.nixlore.dev>
In-Reply-To: <127223@nixpkgs.nixlore.dev>
References: <127223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127223#issuecomment-909988117
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, this is sometimes working and sometimes failing.. I think it's because `gtd-enum-types.h` is generated via a template:

https://gitlab.gnome.org/GNOME/gnome-todo/blob/16762d11f79cc6d04a104d9cd4baf1eb5b0c8a75/src/gtd-enum-types.c.template

And it's not always generated before it's needed for compilation.. Not sure how to report this upstream.
