From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option does not support flakes
Date: Tue, 16 Mar 2021 03:56:34 +0000
Message-ID: <97855.c799925924@nixpkgs.nixlore.dev>
In-Reply-To: <97855@nixpkgs.nixlore.dev>
References: <97855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97855#issuecomment-799925924
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still important to me, but I've got somewhat of a workaround:

https://github.com/cole-h/nixos-config/tree/caac20b38db4e6d5127b11cb7728ff9ef97fb01b/compat

With the above folder layout and contents, one can run `nixos-option <option> -I nixpkgs=./compat` and it should work +/- as expected.
