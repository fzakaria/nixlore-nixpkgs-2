From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsort: init at 1.01
Date: Mon, 05 Oct 2020 05:32:54 +0000
Message-ID: <99606.c703405885@nixpkgs.nixlore.dev>
In-Reply-To: <99606@nixpkgs.nixlore.dev>
References: <99606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99606#issuecomment-703405885
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nicely spotted, fixed.

@volth, should we maybe have the standard perl builder perform the shortening step on Darwin automatically for everything in $out/bin ?
