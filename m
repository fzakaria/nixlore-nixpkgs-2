From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flashbench: 2012-06-06 -> 2020-01-23
Date: Fri, 12 Feb 2021 13:37:52 +0000
Message-ID: <112897.c778199962@nixpkgs.nixlore.dev>
In-Reply-To: <112897@nixpkgs.nixlore.dev>
References: <112897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112897#issuecomment-778199962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I add the `runHook`s to the `installPhase`? I'm not convinced, it's actually useful here.

Otherwise the phases are not run in overlays which is usually expected.
