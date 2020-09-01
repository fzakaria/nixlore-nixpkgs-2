From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: add XDG_SESSION_ID to systemd user environment
Date: Tue, 01 Sep 2020 06:22:24 +0000
Message-ID: <93764.c684431996@nixpkgs.nixlore.dev>
In-Reply-To: <93764@nixpkgs.nixlore.dev>
References: <93764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93764#issuecomment-684431996
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli @hedning Do you have a moment to take a look at this?

Adding the `importVariables` option is sufficient for the use case, so if mixing in `xss-lock` and/or always setting `XDG_SESSION_ID` is too much, I could split this up.
