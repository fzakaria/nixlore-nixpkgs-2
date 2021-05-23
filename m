From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdk-pixbuf: support cross-compilation by disabling introspection and gtk_doc
Date: Sun, 23 May 2021 18:53:42 +0000
Message-ID: <123927.c846608178@nixpkgs.nixlore.dev>
In-Reply-To: <123927@nixpkgs.nixlore.dev>
References: <123927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123927#issuecomment-846608178
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mainly so it's clear that the gating is all related to gtk-doc. But I'm fine with with just gating it on build != host to prevent extra overridable variables.
