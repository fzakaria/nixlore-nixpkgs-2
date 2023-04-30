From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.jinja2: don't build offline documentation by default
Date: Sun, 30 Apr 2023 11:38:34 +0000
Message-ID: <229097.c1529003660@nixpkgs.nixlore.dev>
In-Reply-To: <229097@nixpkgs.nixlore.dev>
References: <229097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229097#issuecomment-1529003660
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im wondering if this causes breakage with other things needing jinja2.

Maybe `enableDocumentation = true;` for jinja2 shouldn't be the default?
