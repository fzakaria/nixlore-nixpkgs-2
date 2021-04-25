From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Sun, 25 Apr 2021 23:05:22 +0000
Message-ID: <107241.c826404272@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-826404272
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After talking with @tomberek we've discovered that cross compilation with darwin as a target seems to just not be supported in nix (see https://github.com/NixOS/nixpkgs/pull/86223/files#r422573401). So I guess I'll close this.
