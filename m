From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP testWaylandHeadless
Date: Mon, 25 Apr 2022 15:25:24 +0000
Message-ID: <168859.c1108720274@nixpkgs.nixlore.dev>
In-Reply-To: <168859@nixpkgs.nixlore.dev>
References: <168859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168859#issuecomment-1108720274
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could generalize this to a `preCheck` + `postCheck` setup hook à la https://github.com/NixOS/nixpkgs/pull/168932, then use it in `testWaylandHeadless`, which will be a useful convenience for nixpkgs' custom tests that don't need to run in the build.
