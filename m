From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pdf2docx init
Date: Wed, 23 Aug 2023 19:14:29 +0000
Message-ID: <250929.c1690505149@nixpkgs.nixlore.dev>
In-Reply-To: <250929@nixpkgs.nixlore.dev>
References: <250929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250929#issuecomment-1690505149
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien thank you for the tip. I'm going to have to ask for your help to test though, my linux machine doesn't have a screen.
I verified that the icon gets converted and that the file is patched.
I just used substitute in place as it's just a single instance, I hope that won't be a problem.
(around the addition of toPythonApplication, there is currently a PR in the repo to fix the gui initial render to look ok, I'm going to wait until it's merged before adding the alias).
