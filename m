From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix static build
Date: Wed, 05 Jan 2022 16:28:00 +0000
Message-ID: <153498.c1005877965@nixpkgs.nixlore.dev>
In-Reply-To: <153498@nixpkgs.nixlore.dev>
References: <153498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153498#issuecomment-1005877965
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe @alyssais or someone else has a better idea to force pkgsStatic to use musl-fts instead of fts.

I can actually do one better: #153615 fixes the underlying problem in fts.
