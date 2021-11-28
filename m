From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Sun, 28 Nov 2021 09:24:07 +0000
Message-ID: <147411.c981052007@nixpkgs.nixlore.dev>
In-Reply-To: <147411@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#issuecomment-981052007
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a small chat with @jtojnar yesterday, and according to him, the issue comes from [this file in php-src](https://github.com/php/php-src/blob/master/ext/tokenizer/Makefile.frag).

According to him, a solution would be to symlink the file from toplevel to the extension directory.

However, improving the build system is something to keep in mind.
