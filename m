From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: random crash with "stack smashing detected" in logs
Date: Sat, 18 Dec 2021 09:54:06 +0000
Message-ID: <151133.c997178583@nixpkgs.nixlore.dev>
In-Reply-To: <151133@nixpkgs.nixlore.dev>
References: <151133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151133#issuecomment-997178583
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've never met this issue. I'm curios why switching to `clang` would "fix" it, or is it just hide things via disabling stack protection?

Just a note: using `clang` + `jemalloc` may suffer mis-compilation (#146382), but there's already a fix for it in `staging-next` #148107. So this should be fine.
