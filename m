From: "ellie" <ellie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atuin: set broken for aarch64-darwin
Date: Mon, 13 Dec 2021 17:20:10 +0000
Message-ID: <148544.c992698305@nixpkgs.nixlore.dev>
In-Reply-To: <148544@nixpkgs.nixlore.dev>
References: <148544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148544#issuecomment-992698305
X-GitHub-Login: ellie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all

I've confirmed via three M1 macbooks, at least two of which are running Monterey, that Atuin builds and runs just fine natively. We've also confirmed that it builds successfully under nix. I think there must be something separate going on with @shinzui and @ixnij's environment that may be causing problems

Please see: https://github.com/ellie/atuin/issues/220

cc @uhthomas and @conradludgate, both of whom have build Atuin on M1 other than myself
