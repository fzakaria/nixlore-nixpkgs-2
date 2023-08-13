From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: avoid unreliable parallel building
Date: Sun, 13 Aug 2023 09:50:34 +0000
Message-ID: <248747.c1676302261@nixpkgs.nixlore.dev>
In-Reply-To: <248747@nixpkgs.nixlore.dev>
References: <248747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248747#issuecomment-1676302261
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative workaround: generate translations sequentially before the actual build: https://github.com/NixOS/nixpkgs/pull/248886
