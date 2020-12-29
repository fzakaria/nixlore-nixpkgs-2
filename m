From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add randomizedDelaySec, persistent options to nix-gc and auto-upgrade
Date: Tue, 29 Dec 2020 11:38:55 +0000
Message-ID: <107805.c752045803@nixpkgs.nixlore.dev>
In-Reply-To: <107805@nixpkgs.nixlore.dev>
References: <107805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107805#issuecomment-752045803
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good idea. I changed it, so if user already has set it's own dates then it will use them. But defaults are changes to work in laptop environment (and that doesn't break servers). Also updated comments a bit to indicate that dates accepts fixed date/time or intervals. And the Persistent is important to make intervals works on laptops.
