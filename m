From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.getExe: Do not make assumptions about the main program
Date: Thu, 03 Aug 2023 12:16:09 +0000
Message-ID: <246386.c1663875792@nixpkgs.nixlore.dev>
In-Reply-To: <246386@nixpkgs.nixlore.dev>
References: <246386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246386#issuecomment-1663875792
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you telling me `mainProgram` is null by default??

No, it's unset.

> What about this? https://ryantm.github.io/nixpkgs/stdenv/meta/#var-meta-mainProgram

That's clearly wrong.
