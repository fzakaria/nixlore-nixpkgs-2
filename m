From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Thu, 23 Sep 2021 16:30:15 +0000
Message-ID: <138783.c925971638@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-925971638
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking a bit through the ffi calls in the gui code, it seems to be requiring more stuff on darwin
https://github.com/racket/gui/search?q=ffi-lib
OpenGL, CoreServices, Cocoa, ApplicationServices, Carbon

I think adding those frameworks can be tested.
