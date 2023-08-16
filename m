From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Wed, 16 Aug 2023 12:39:36 +0000
Message-ID: <249268.c1680529736@nixpkgs.nixlore.dev>
In-Reply-To: <249268@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#issuecomment-1680529736
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of using a binary wrapper, does setting `LSArchitecturePriority` in the info.plist to `stdenv.hostPlatform.darwinArch` and `LSRequiresNativeExecution` to `true` work to run it natively when using a script-based wrapper?
