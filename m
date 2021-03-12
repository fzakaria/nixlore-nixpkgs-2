From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix-store-core: unbreak build on darwin
Date: Fri, 12 Mar 2021 19:00:35 +0000
Message-ID: <115928.c797687313@nixpkgs.nixlore.dev>
In-Reply-To: <115928@nixpkgs.nixlore.dev>
References: <115928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115928#issuecomment-797687313
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we indeed just made a release 8)

For the `Core` the macOS build test was passing, and `tasty-discover` override is solved.

But it is a time window when Hackage in Nixpkgs is not updated, and we need updated Hackage to show that patch to Nixpkgs works.
