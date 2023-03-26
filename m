From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ounit2: 2.2.6 -> 2.2.7
Date: Sun, 26 Mar 2023 18:59:49 +0000
Message-ID: <222524.c1484187559@nixpkgs.nixlore.dev>
In-Reply-To: <222524@nixpkgs.nixlore.dev>
References: <222524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222524#issuecomment-1484187559
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that in a lot of places we explicitly say `duneVersion = "3"`. I think it would be better to just remove these entirely and rely on the default value. If we ever bump duneVersion to 4, then we can always override packages where there is breakage. Otherwise, it is going to be a big pain to update all of these separately.
