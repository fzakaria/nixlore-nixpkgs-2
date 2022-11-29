From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: 0.9.5 -> 0.9.6
Date: Tue, 29 Nov 2022 20:42:45 +0000
Message-ID: <121712.c1331277038@nixpkgs.nixlore.dev>
In-Reply-To: <121712@nixpkgs.nixlore.dev>
References: <121712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121712#issuecomment-1331277038
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @scalavision, afaik Mill supports even jdk17 these days, do you think we can remove this override? I'd say let's use the same one as e.g. sbt does, and folks can roll back with an overlay if they need to.
