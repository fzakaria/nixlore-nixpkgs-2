From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.evalModules: Add extendModules and type to result
Date: Thu, 28 Oct 2021 11:12:23 +0000
Message-ID: <143207.c953745219@nixpkgs.nixlore.dev>
In-Reply-To: <143207@nixpkgs.nixlore.dev>
References: <143207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143207#issuecomment-953745219
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests pass and hashes are unchanged for `nixosTests.nginx`, `nixosTests.specialisation` and the manual `((import ./. {}).nixos {}).config.system.build.manual.manualHTML`. EDIT: specialisation only until the "rephrase" commit, which changes option order. EDIT 2: Reverted that to expedite this pr.
