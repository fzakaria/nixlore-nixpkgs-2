From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: add config for associations between mimetypes and applications
Date: Fri, 23 Apr 2021 11:19:41 +0000
Message-ID: <120087.c825589263@nixpkgs.nixlore.dev>
In-Reply-To: <120087@nixpkgs.nixlore.dev>
References: <120087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120087#issuecomment-825589263
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody with more experience on NixOS modules correct me, but I think soft-enabling the module based on if settings are set is a bad idea.

The `xdg.mime.enable` collision is unfortunate indeed. How about moving this to a new module, `xdg.mimeApps`, like done by HM?

CC @jtojnar as the freedesktop team.
