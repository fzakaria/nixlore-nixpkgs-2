From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 21:21:57 +0000
Message-ID: <253711.c1722318814@nixpkgs.nixlore.dev>
In-Reply-To: <253711@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#issuecomment-1722318814
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonImportsCheck` is not a part of `checkPhase`, its in `postInstall` I think.

Reguarding the checks, I prefer to be explicit about them, indicating they are enabled (by setting `[native]checkInputs`) or disabled (`doCheck = false; # with some reason`).

Also i forgot to mention it, but this is highly impressive as a first contribution. Welcome to nixpkgs.
