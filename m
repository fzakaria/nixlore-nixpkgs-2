From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XEmbed tray icons on MATE became broken
Date: Mon, 26 Dec 2022 10:01:59 +0000
Message-ID: <122053.c1365050539@nixpkgs.nixlore.dev>
In-Reply-To: <122053@nixpkgs.nixlore.dev>
References: <122053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122053#issuecomment-1365050539
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no. Likely gtk3 can be the issue, [gtk3 itself has some optional dependency](https://gitlab.gnome.org/search?search=xdamage&project_id=665&group_id=8&search_code=true&repository_ref=gtk-3-24). I started a build on my proposed fix.
