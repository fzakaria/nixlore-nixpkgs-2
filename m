From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutar: make reproducible by default
Date: Sun, 15 May 2022 14:45:17 +0000
Message-ID: <107251.c1126956154@nixpkgs.nixlore.dev>
In-Reply-To: <107251@nixpkgs.nixlore.dev>
References: <107251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107251#issuecomment-1126956154
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue with this that was mentioned by @FRidh, is that we still do not have `nix shell` as officially supported cli, but only `nix-shell`. This pr will make *all* users of `nix-shell` see this behaviour from `tar`, even those that just wanted a `tar` executable for their own use?
