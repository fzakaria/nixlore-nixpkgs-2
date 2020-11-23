From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: add debug versions
Date: Mon, 23 Nov 2020 07:52:47 +0000
Message-ID: <103287.c731990157@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287#issuecomment-731990157
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debug symbols don't work on macOS, however I tested on nixOS and was able to build them.
I don't understand why the debug symbols don't work on macOS, but most probably they won't be used on that platform.
debug symbols would mostly be used to debug a prod issue in my opinion (That is also what I intend to use them for).

As far as I'm concerned this is ready to merge.
@ocharles @thoughtpolice @danbst @globin @marsam

Let me know if anything.
