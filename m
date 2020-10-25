From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix build on darwin
Date: Sun, 25 Oct 2020 07:05:53 +0000
Message-ID: <101441.c716104027@nixpkgs.nixlore.dev>
In-Reply-To: <101441@nixpkgs.nixlore.dev>
References: <101441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101441#issuecomment-716104027
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opted to use @r-burns solution with `LDFLAGS="-Wl,-w"`, because AFAIK that warning is harmless, and ruby is the only one affected
