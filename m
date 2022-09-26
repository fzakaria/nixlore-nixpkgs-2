From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build gnumake with guile Support
Date: Mon, 26 Sep 2022 06:52:53 +0000
Message-ID: <181188.c1257560494@nixpkgs.nixlore.dev>
In-Reply-To: <181188@nixpkgs.nixlore.dev>
References: <181188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181188#issuecomment-1257560494
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/181536 was merged a while ago and `nix-shell -p 'gnumake.override { guileSupport = true; }'` works in current unstable. Let's declare it done.
