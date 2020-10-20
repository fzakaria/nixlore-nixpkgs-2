From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git error: No space left on device
Date: Tue, 20 Oct 2020 13:38:45 +0000
Message-ID: <101140.c712856867@nixpkgs.nixlore.dev>
In-Reply-To: <101140@nixpkgs.nixlore.dev>
References: <101140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101140#issuecomment-712856867
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that if I prefix the command with `TMPDIR=/tmp ` it works.
