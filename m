From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: init at 0.0.45
Date: Sat, 10 Apr 2021 16:31:36 +0000
Message-ID: <118340.c817162981@nixpkgs.nixlore.dev>
In-Reply-To: <118340@nixpkgs.nixlore.dev>
References: <118340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118340#issuecomment-817162981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@legendofmiracles You are importing stuff from `/home/nix/qmk_firmware/lib/python/qmk`. That's unlikely to work. Instead, someone should package qmk_firmware. See https://github.com/NixOS/nixpkgs/pull/109639.
