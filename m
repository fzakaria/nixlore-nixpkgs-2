From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correctly joining `LD_LIBRARY_PATH` and similar bash variables throughout nixpkgs
Date: Thu, 04 Nov 2021 18:32:09 +0000
Message-ID: <144646.c961310927@nixpkgs.nixlore.dev>
In-Reply-To: <144646@nixpkgs.nixlore.dev>
References: <144646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144646#issuecomment-961310927
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, in cases like that it would be useful to have your helper function to handle the variable expansion wizardry. Or alternatively, we could hookify addToSearchPath et al. so it's possible to `source` in non-stdenv scenarios.
