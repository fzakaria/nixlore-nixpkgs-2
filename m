From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Sat, 19 Aug 2023 07:31:03 +0000
Message-ID: <249268.c1684879559@nixpkgs.nixlore.dev>
In-Reply-To: <249268@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#issuecomment-1684879559
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of using a binary wrapper, does setting `LSArchitecturePriority` in the info.plist to `stdenv.hostPlatform.darwinArch` and `LSRequiresNativeExecution` to `true` work to run it natively when using a script-based wrapper?

@reckenrode From my testing, this doesn't work and at least one other person online had this same experience:

https://stackoverflow.com/a/68208374
