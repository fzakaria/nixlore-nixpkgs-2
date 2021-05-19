From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: Remove default java.library.path
Date: Wed, 19 May 2021 21:28:56 +0000
Message-ID: <123708.c844487371@nixpkgs.nixlore.dev>
In-Reply-To: <123708@nixpkgs.nixlore.dev>
References: <123708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123708#issuecomment-844487371
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was hoping this solves my JRuby bug which it does not. JRuby uses https://github.com/jnr/jnr-ffi which also pulls in some system libraries for now (chatting with @headius).

The patch is still meaningful and helps isolate JDK but there's more fish to fry here for the linked bug if we want to get away from having to manually specify _LD_LIBRARY_PATH_
