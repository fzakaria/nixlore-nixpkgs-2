From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Tue, 25 May 2021 19:25:58 +0000
Message-ID: <123927.c848200854@nixpkgs.nixlore.dev>
In-Reply-To: <123927@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#issuecomment-848200854
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated so withGtkDoc is not a parameter but is a let-expression, because having it as input parameter is probably not very useful.
