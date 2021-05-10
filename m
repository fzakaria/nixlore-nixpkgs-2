From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycflow2dot: init at 0.2.3
Date: Mon, 10 May 2021 23:51:11 +0000
Message-ID: <122307.c837513556@nixpkgs.nixlore.dev>
In-Reply-To: <122307@nixpkgs.nixlore.dev>
References: <122307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122307#issuecomment-837513556
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we use a makeWrapper?

i suppose that could be done, though the fact even the build environment has a locale set, makes me think this is an issue with nix-shell, or at least something that shouldn't be enforced in a wrapper
(is it possible to provide a fallback option so a calling environment's locale takes precedence?)
