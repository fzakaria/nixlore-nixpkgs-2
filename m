From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser-bundle-bin segmentation fault
Date: Wed, 17 Nov 2021 15:49:56 +0000
Message-ID: <146401.c971710458@nixpkgs.nixlore.dev>
In-Reply-To: <146401@nixpkgs.nixlore.dev>
References: <146401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146401#issuecomment-971710458
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be related to hardened malloc (it was changed to being on by default in https://github.com/NixOS/nixpkgs/commit/5499f32f080874af2b88e691c349aad913e8267e).  Have you tried passing `useHardenedMalloc = false`?  You'll have to determine for yourself whether doing so is prudent.
