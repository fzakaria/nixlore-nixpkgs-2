From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sile: Drop broken flag on Darwin
Date: Mon, 05 Sep 2022 07:49:29 +0000
Message-ID: <189582.c1236655586@nixpkgs.nixlore.dev>
In-Reply-To: <189582@nixpkgs.nixlore.dev>
References: <189582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189582#issuecomment-1236655586
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the sleuthing on this @OPNA2608.

Maybe the best course would be to figure out how to fix instead of hack whatever is going on with the `preFixup` bit. Is that because of the call to `mktemp` in `make selfcheck` for the upstream project or is there some other root cause there?
