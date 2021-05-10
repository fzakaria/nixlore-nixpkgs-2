From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goss: init at 0.3.16
Date: Mon, 10 May 2021 15:36:07 +0000
Message-ID: <121497.c836849567@nixpkgs.nixlore.dev>
In-Reply-To: <121497@nixpkgs.nixlore.dev>
References: <121497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121497#issuecomment-836849567
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I made this change after trying to package `dgoss` which depends on `goss` being statically linked (otherwise we get a `not found` error).
