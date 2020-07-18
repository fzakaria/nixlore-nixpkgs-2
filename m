From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gama: init at 2.09
Date: Sat, 18 Jul 2020 14:12:52 +0000
Message-ID: <93406.c660488903@nixpkgs.nixlore.dev>
In-Reply-To: <93406@nixpkgs.nixlore.dev>
References: <93406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93406#issuecomment-660488903
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `checkInputs` is automatically included in `nativeBuildInputs` if `doCheck = true`. So maybe thats unnecessary listed twice?

Yes it could, but I got those separated so it is clear that `octave` and `libxml2` are only used when running tests. Merging both would work flawlessly but I am not sure it will improve maintainability.
