From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchdarcs: support fetching by commit hash
Date: Wed, 28 Dec 2022 12:03:41 +0000
Message-ID: <205115.c1366601093@nixpkgs.nixlore.dev>
In-Reply-To: <205115@nixpkgs.nixlore.dev>
References: <205115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205115#issuecomment-1366601093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feels like something you should merge into staging, but the reality seems to be that... literally zero packages depend on this? Is that right? In that case this can go into master, correct?

They are not rebuild because of the fixed output derivation. Only things that trigger mass rebuilds go to staging.
