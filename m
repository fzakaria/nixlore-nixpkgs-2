From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info: fix cross
Date: Mon, 24 Apr 2023 21:29:23 +0000
Message-ID: <228010.c1520851146@nixpkgs.nixlore.dev>
In-Reply-To: <228010@nixpkgs.nixlore.dev>
References: <228010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228010#issuecomment-1520851146
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It targets staging-next because it depends on libqmi, and libqmi doesn't cross-compile on master, but does in staging-next.
