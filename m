From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brasero: added cdrtools dependency.
Date: Tue, 07 Jul 2020 14:25:38 +0000
Message-ID: <92143.c654900760@nixpkgs.nixlore.dev>
In-Reply-To: <92143@nixpkgs.nixlore.dev>
References: <92143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92143#issuecomment-654900760
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is weird, cdrtools are actually used in the wrapper:

https://github.com/NixOS/nixpkgs/blob/daec48f47c050789e182dce61ea349d11a80968a/pkgs/tools/cd-dvd/brasero/wrapper.nix

**Edit:** oh, right the wrapper did not update the desktop files to point to the wrapped executable.
