From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Switch to lucid as the default toolkit
Date: Sat, 03 Sep 2022 14:05:38 +0000
Message-ID: <189543.c1236126922@nixpkgs.nixlore.dev>
In-Reply-To: <189543@nixpkgs.nixlore.dev>
References: <189543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189543#issuecomment-1236126922
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > People running X should not use the PGTK port. The only use it has is
> > to support Wayland and Broadway.
> > And it's not intentional. Rather, it's a bug in the various GTK input
> > modules out there that isn't likely to ever be fixed. Just treat it as
> > a limitation of the PGTK port and don't use it unless you have to.
> > ---Po Lu, https://lists.gnu.org/archive/html/emacs-devel/2022-02/msg00596.html

I read this comment before posting my comment above.

My instance is more that people will start running PGTK in X, specially because PGTK fixes a bunch of long term issues in the GTK3 port (less redrawings, better font rendering, etc.), and this will, I hope, result in bug fixes being done in the PGTK port for X once it became widely available (after Emacs 29 is released).

So while I don't expect us switching to PGTK by default in 29, I can see PGTK becoming stable enough in the future that it will be recommended by upstream eventually.
