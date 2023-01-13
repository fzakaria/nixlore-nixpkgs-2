From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: move gtk3 from runtimeDependencies to buildInputs
Date: Fri, 13 Jan 2023 21:26:10 +0000
Message-ID: <210559.c1382409148@nixpkgs.nixlore.dev>
In-Reply-To: <210559@nixpkgs.nixlore.dev>
References: <210559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210559#issuecomment-1382409148
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be getting something wrong, gtk3 is still needed, although the program runs fine without it, but the dpkg information shows that this package depends on libgtk3.
I reorganized this pr now
