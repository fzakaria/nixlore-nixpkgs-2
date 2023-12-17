From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Sun, 17 Dec 2023 15:02:42 +0000
Message-ID: <106844.c1859196042@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-1859196042
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that when I explicitly install `gnome3.adwaita-icon-theme` in my profile this bug goes away.

That is the proper fix – `adwaita-icon-theme` being listed in `buildInputs` actually does not do anything.
