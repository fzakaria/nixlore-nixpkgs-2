From: "danjl1100" <danjl1100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request - Kopia
Date: Tue, 10 Feb 2026 18:19:48 +0000
Message-ID: <163024.c3879925510@nixpkgs.nixlore.dev>
In-Reply-To: <163024@nixpkgs.nixlore.dev>
References: <163024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163024#issuecomment-3879925510
X-GitHub-Login: danjl1100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not critical, but it might simplify things if the nixos module is added to nixpkgs after the kopia release with a fix to this issue lands in nixpkgs: https://github.com/kopia/kopia/issues/3783

I'm not sure on the timeline for that, but just wanted to spread awareness of a possible simplification.
That said, I haven't looked too deeply in the proposed module... does it expose these arguments that might change names? (old names becoming deprecated)
