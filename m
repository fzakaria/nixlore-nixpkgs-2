From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: 54 -> 55
Date: Thu, 13 Apr 2023 15:32:12 +0000
Message-ID: <225571.c1507178656@nixpkgs.nixlore.dev>
In-Reply-To: <225571@nixpkgs.nixlore.dev>
References: <225571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225571#issuecomment-1507178656
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The request was about the position of `postPatch` in the `default.nix`. It should come after the `patches` array, not just before `postFixup`.
