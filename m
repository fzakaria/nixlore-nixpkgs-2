From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: pass always -B and -L together to avoid mixing parts of libc
Date: Thu, 03 Feb 2022 21:49:11 +0000
Message-ID: <158047.c1029433781@nixpkgs.nixlore.dev>
In-Reply-To: <158047@nixpkgs.nixlore.dev>
References: <158047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158047#issuecomment-1029433781
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was too impatient. After a few packages it still fails. I probably need to find the opposite place where only `-L` is injected. Will debug a bit more.
