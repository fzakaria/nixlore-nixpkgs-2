From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 12:31:20 +0000
Message-ID: <242009.c1744871257@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1744871257
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No but like, specifically? What functionality is required to run a greeter that Weston is missing?

It's not a matter of required but a matter of nice to have I guess. WIth Weston it will work but with kwin it will work way more nicely I believe. E.g. Weston seem to not to support xdg-positioner (at least I have popups out of screen when running weston nested to test something).
