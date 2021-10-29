From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: move nixos test to installCheck
Date: Fri, 29 Oct 2021 15:55:36 +0000
Message-ID: <143687.r793212936@nixpkgs.nixlore.dev>
In-Reply-To: <143687@nixpkgs.nixlore.dev>
References: <143687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143687#pullrequestreview-793212936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think it is preferable here to define the test in `passthru.tests`. That way, the test is only ran when you want to (and here by ofborg), instead of forcing to download a 23 MB file.
