From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: add module support to gnome-panel for installing applets
Date: Tue, 01 Jun 2021 09:41:33 +0000
Message-ID: <125180.c851985657@nixpkgs.nixlore.dev>
In-Reply-To: <125180@nixpkgs.nixlore.dev>
References: <125180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125180#issuecomment-851985657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gappsWrapperArgs` mostly gets populated by a separate phase before `fixupPhase` so `installPhase` will not see them yet. Might also need glib for the setup hook but maybe that is propagated.
