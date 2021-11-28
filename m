From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: resolve wrapper load-path at build time
Date: Sun, 28 Nov 2021 14:15:42 +0000
Message-ID: <141186.c981092981@nixpkgs.nixlore.dev>
In-Reply-To: <141186@nixpkgs.nixlore.dev>
References: <141186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141186#issuecomment-981092981
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou Personally I find it worth-while since it shaves a couple of percent off my Emacs startup time. I try to keep GUI Emacs startup to ready editor in 200–250ms, which gives a decent, mostly instant, feel. So even if this patch is not accepted for mainline Nixpkgs, I would maintain it in my own fork 🙂
