From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: 1.48.0 -> 1.48.4
Date: Sat, 06 Aug 2022 12:33:40 +0000
Message-ID: <185015.c1207206899@nixpkgs.nixlore.dev>
In-Reply-To: <185015@nixpkgs.nixlore.dev>
References: <185015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185015#issuecomment-1207206899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In case they are still needed: I reckon the `exec -a "$0"` pattern doesn't work when invoking other scripts. How would I get the env vars into those virt-* scripts? some `substituteInPlace` trickery?

You can wrap any script or executable and set extra environment variables.
