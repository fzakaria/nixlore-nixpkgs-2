From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs refactor
Date: Fri, 02 Jun 2023 01:43:42 +0000
Message-ID: <233301.c1573012614@nixpkgs.nixlore.dev>
In-Reply-To: <233301@nixpkgs.nixlore.dev>
References: <233301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233301#issuecomment-1573012614
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> xwidgets is broken with emacs29-pgtk as it depends on withX which is false with pgtk so the dependencies are not being added. It otherwise works fine if those dependencies are added.

Should PGTK include XWidgets?

> As for withX in general, we need to decide if it means "X11R6 and nothing else" or "something X-like which also includes GTK with wayland". 

I vote for "pure X".
