From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Wed, 12 Jan 2022 06:40:40 +0000
Message-ID: <154479.c1010689505@nixpkgs.nixlore.dev>
In-Reply-To: <154479@nixpkgs.nixlore.dev>
References: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479#issuecomment-1010689505
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution works with debians version of libcurl. That was a second mistake misunderstanding local directory loading being default.
Why libcurl is segfaulting in the fhs-env (when the debian package isn't present) is something I'm trying to sort out now.
