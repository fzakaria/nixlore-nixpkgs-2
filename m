From: "axeltlarsson" <axeltlarsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.postgrest fails to build on aarch64-darwin
Date: Wed, 10 Aug 2022 20:30:34 +0000
Message-ID: <185725.c1211235155@nixpkgs.nixlore.dev>
In-Reply-To: <185725@nixpkgs.nixlore.dev>
References: <185725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185725#issuecomment-1211235155
X-GitHub-Login: axeltlarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout Sorry about the confusion, was using an outdated channel (I thought I updated it but needed sudo), updated the description with correct error output now. `configurator-pg` is *not* broken, but `postgrest` is, but I have hopes it will be fixed with a new version: https://github.com/PostgREST/postgrest/issues/2412
