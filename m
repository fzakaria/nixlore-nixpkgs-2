From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add filterFiles to lib and lib.sources
Date: Mon, 24 Oct 2022 11:27:26 +0000
Message-ID: <188301.c1288894192@nixpkgs.nixlore.dev>
In-Reply-To: <188301@nixpkgs.nixlore.dev>
References: <188301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188301#issuecomment-1288894192
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is unclear to me why `filterSource` passes absolute paths to the filter function instead of paths relative to the source you're filtering.

Path values in Nix are always absolute. I don't think diverging from that is a great idea, because it creates a patch interface, compared to the other source functions.
