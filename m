From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: dont set headers in static web-app nix file or make them replaceable
Date: Fri, 23 Apr 2021 13:59:44 +0000
Message-ID: <120223.c825679185@nixpkgs.nixlore.dev>
In-Reply-To: <120223@nixpkgs.nixlore.dev>
References: <120223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120223#issuecomment-825679185
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `extraConfig = lib.mkForce ''# entirely replace extraConfig with this'';`?
