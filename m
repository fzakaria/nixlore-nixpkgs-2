From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [20.09] Staging next
Date: Wed, 11 Nov 2020 19:37:22 +0000
Message-ID: <102662.c725620623@nixpkgs.nixlore.dev>
In-Reply-To: <102662@nixpkgs.nixlore.dev>
References: <102662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102662#issuecomment-725620623
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it was failed so it wasn't cached.  And I couldn't make Hydra retry it with fixed URL, because it was rerunning with the old one due to the output hash being the same (and thus thinking it's the same derivation).  EDIT: I mean, I most likely wouldn't think of such an issue if I were writing hydra...
