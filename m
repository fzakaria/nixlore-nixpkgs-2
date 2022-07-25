From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtbase: Fix build for aarch64-darwin
Date: Mon, 25 Jul 2022 08:30:04 +0000
Message-ID: <180327.c1193746219@nixpkgs.nixlore.dev>
In-Reply-To: <180327@nixpkgs.nixlore.dev>
References: <180327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180327#issuecomment-1193746219
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jiegec I will check this patch and update PR. But AFAIK `if [ "$linkerOutput" != "/dev/null" ]; then` not only for qt but also for some qt dependencies.
