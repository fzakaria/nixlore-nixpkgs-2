From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add exec, eachSystem, mkApp functions
Date: Sun, 15 May 2022 19:28:32 +0000
Message-ID: <173006.c1127004882@nixpkgs.nixlore.dev>
In-Reply-To: <173006@nixpkgs.nixlore.dev>
References: <173006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173006#issuecomment-1127004882
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Flakes are still an experimental feature. Merging anything related to them in lib only serves to ossify the current interface which still isn't standardised.

Please join https://github.com/NixOS/rfcs/pull/82

> But about dropping one needless dependency for a lot of users that pollutes the dependency tree in the lockfile

This really shouldn't matter. If the size of the lockfile already matters around this small number of dependencies, that would be indicative of a significant problem in the design of Flakes.

> `mkApp`

This reads like you're constructing a deferred, inspectable function application or something. Might be my personal professional deformation though.
