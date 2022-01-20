From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Jan 2022 11:30:24 +0000
Message-ID: <155851.c1017404482@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1017404482
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah it's all pre-compiled at once

when it comes to compilatioin, there was another problems that I had:
- cl-unicode generates files during compilation, which failed when ASDF output is set to storeDir. Workaround was to compile first into pwd, then use $out of that as an $src of the next build
