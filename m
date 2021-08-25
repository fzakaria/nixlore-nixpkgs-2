From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-c: unvendor curl dependency
Date: Wed, 25 Aug 2021 22:25:45 +0000
Message-ID: <135030.c905917494@nixpkgs.nixlore.dev>
In-Reply-To: <135030@nixpkgs.nixlore.dev>
References: <135030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135030#issuecomment-905917494
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it seems that cargo-c on latest version doesn't compile on darwin (requiring a SystemConfiguration dependency).
I'm testing compilation. I will test this PR as well. This could potentially be a fix for darwin compilation (which is blocking staging-next).
