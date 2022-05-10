From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapGAppsHook taints build environment with wrong/its stdenv
Date: Tue, 10 May 2022 11:02:33 +0000
Message-ID: <172249.c1122242241@nixpkgs.nixlore.dev>
In-Reply-To: <172249@nixpkgs.nixlore.dev>
References: <172249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172249#issuecomment-1122242241
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like we're hitting https://github.com/NixOS/nixpkgs/issues/148189. Maybe we can add `cc` or `cctools` to `deps` only on aarch64-darwin for the time being.
