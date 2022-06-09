From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] digidoc: Replace wrap with rpath addition
Date: Thu, 09 Jun 2022 00:49:22 +0000
Message-ID: <176693.c1150555140@nixpkgs.nixlore.dev>
In-Reply-To: <176693@nixpkgs.nixlore.dev>
References: <176693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176693#issuecomment-1150555140
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should still keep the link to the upstream issue / PR.

Alright.

> Any idea on why you need to patch both the `.so` and the executable?

Because `qdigidoc4` itself has code to load `opensc-pkcs11.so`, just like `libdigidocpp.so` does.
