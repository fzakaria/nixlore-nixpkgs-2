From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 18 Jan 2021 14:29:57 +0000
Message-ID: <100655.c762285657@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-762285657
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was using only PRESSURE_VESSEL_VERBOSE, will try with STEAM_LINUX_RUNTIME_VERBOSE to see if more helpful logs pop up.

There's only a difference if you are debugging the wrapper shell scripts that start the whole thing off. Once you get into C code, they should be equivalent.
