From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Content addressed mailutils fails to build
Date: Tue, 15 Jun 2021 06:21:42 +0000
Message-ID: <121813.c861209431@nixpkgs.nixlore.dev>
In-Reply-To: <121813@nixpkgs.nixlore.dev>
References: <121813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121813#issuecomment-861209431
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't realize there was a targeted fix in the nix repo yet, but I've attempted to rebuild my system again with `contentAddressedByDefault = true;` and without any substituters. Took about 36h, but rebuilding the world worked this time.
