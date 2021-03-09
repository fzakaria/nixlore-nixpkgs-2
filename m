From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages: Unbreak fakedata and fakedata-quickcheck and string-random
Date: Tue, 09 Mar 2021 11:48:24 +0000
Message-ID: <115509.c793771257@nixpkgs.nixlore.dev>
In-Reply-To: <115509@nixpkgs.nixlore.dev>
References: <115509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115509#issuecomment-793771257
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout The explanation normally is, that the package has a build-input which cannot be found on hackage.

In this case however I can find string-random when grepping through the broken list in the yaml file. @markus1189 can you check again?
