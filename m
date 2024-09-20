From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm: remove derivation
Date: Fri, 20 Sep 2024 13:25:07 +0000
Message-ID: <141812.c2363733727@nixpkgs.nixlore.dev>
In-Reply-To: <141812@nixpkgs.nixlore.dev>
References: <141812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141812#issuecomment-2363733727
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to use an older version of software is to add a new nixpkgs input (in your flake) pinned to the version where it existed, then you can consume the package from there.
