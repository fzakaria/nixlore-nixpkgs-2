From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] php: add new Composer builder
Date: Wed, 13 Sep 2023 15:46:01 +0000
Message-ID: <248184.c1717887901@nixpkgs.nixlore.dev>
In-Reply-To: <248184@nixpkgs.nixlore.dev>
References: <248184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248184#issuecomment-1717887901
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The new builder should support this kind of repo, but I have the feeling that you reached the limit for accessing that repo, that's why you get the error. Maybe this is something we could improve at some point (I have no clue how yet).

Ok, Thank you for the information. I don't have the throttling message and `composer i` is working for me inside pure nix-shell created using the (failing) derivation I linked above. I will try to debug this on my side.
