From: "robertoschwald" <robertoschwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 3.14.1 -> 4.0.4
Date: Fri, 19 Feb 2021 13:01:29 +0000
Message-ID: <105983.c782059895@nixpkgs.nixlore.dev>
In-Reply-To: <105983@nixpkgs.nixlore.dev>
References: <105983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105983#issuecomment-782059895
X-GitHub-Login: robertoschwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still problem with this derivation is that some things do not work, as the directories are read-only, e.g. Geo-IP db updates or plugin installations. Imho all changeable data should reside below $dataDir. There already is a PR to fix this for GeoIP. #100617 but basically this is an upstream problem.
