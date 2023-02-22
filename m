From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeflate: 1.8 -> 1.17; use cmake, add pkg-config
Date: Wed, 22 Feb 2023 06:08:04 +0000
Message-ID: <217524.c1439487428@nixpkgs.nixlore.dev>
In-Reply-To: <217524@nixpkgs.nixlore.dev>
References: <217524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217524#issuecomment-1439487428
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please add `outputs = [ "out" "dev" "lib" ];`

For some reason, `nixpkgs-review pr 217524` failed for me with error on some unrelated package, but I checked out your commit and it builds fine for me, both static and dynamtic version. I don't think I have proper approve button, but clicked on emoji, fwiw.

Don't have merge rights myself.
