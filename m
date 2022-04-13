From: "LutzCle" <LutzCle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: Wayland support
Date: Wed, 13 Apr 2022 11:43:44 +0000
Message-ID: <168421.c1097952903@nixpkgs.nixlore.dev>
In-Reply-To: <168421@nixpkgs.nixlore.dev>
References: <168421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168421#issuecomment-1097952903
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I revised the commit to only pass through the necessary environment variables instead of setting them.

Passing through XCURSOR_PATH fixes the mouse cursor theme.
