From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheels in separate derivation
Date: Wed, 27 Apr 2022 07:01:22 +0000
Message-ID: <170577.c1110619249@nixpkgs.nixlore.dev>
In-Reply-To: <170577@nixpkgs.nixlore.dev>
References: <170577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170577#issuecomment-1110619249
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After 22.05 I want to pick up https://github.com/NixOS/nixpkgs/pull/102613 again and merge that. Once that is done, I will split the building and testing. `buildPython*` will then get two new parameters, `separateBuild` and `separateCheck`.
