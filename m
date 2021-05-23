From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Sun, 23 May 2021 18:01:47 +0000
Message-ID: <123927.c846601680@nixpkgs.nixlore.dev>
In-Reply-To: <123927@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#issuecomment-846601680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, removing the null  check sounds good.

Why do you think `withGtkDoc` is useful?
