From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add an "addPackages" utility to python buildEnv
Date: Thu, 03 Dec 2026 01:04:39 +0000
Message-ID: <97467.c7363922940@nixpkgs.nixlore.dev>
In-Reply-To: <97467@nixpkgs.nixlore.dev>
References: <97467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97467#issuecomment-7363922940
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the `addPackages` helper still wanted? On master, `(python3.withPackages f).override (old: { extraLibs = old.extraLibs ++ [ ... ]; })` gives the same drvPath as `python3.withPackages` with both package sets. Thanks!
