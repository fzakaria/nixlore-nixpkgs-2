From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tomlkit: Enable tests
Date: Tue, 26 Jul 2022 22:52:14 +0000
Message-ID: <182967.c1196060517@nixpkgs.nixlore.dev>
In-Reply-To: <182967@nixpkgs.nixlore.dev>
References: <182967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182967#issuecomment-1196060517
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tomlkit` it already bumped to 0.11.1 in staging (see 796dacca7e8278c3561481ed5869939c2501b1bb), though it lacks the test enablement, which is valuable. Suggest you rebase this to staging (using the https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging technique) and make this just a test-enablement PR.
