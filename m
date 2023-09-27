From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallia: 1.1.4 -> 1.3.0
Date: Wed, 27 Sep 2023 11:04:30 +0000
Message-ID: <257633.c1737179738@nixpkgs.nixlore.dev>
In-Reply-To: <257633@nixpkgs.nixlore.dev>
References: <257633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257633#issuecomment-1737179738
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`platformdirs` and `exitcode` (https://github.com/NixOS/nixpkgs/pull/257636) is needed as `nativeCheckInputs`.

There seems also be an issue with `pydantic` during the check phase.
