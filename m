From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: better error when trying to order submodules and optionTypes
Date: Fri, 08 Jul 2022 13:08:03 +0000
Message-ID: <180701.c1178970179@nixpkgs.nixlore.dev>
In-Reply-To: <180701@nixpkgs.nixlore.dev>
References: <180701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180701#issuecomment-1178970179
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the linked home manager PR, it'd be wise to contribute the dag type, or a similar type to `nixpkgs` where it can be unit tested with the rest of the modules system, so that we won't accidentally break it in the future.
