From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gama: init at 2.09
Date: Sat, 18 Jul 2020 14:08:54 +0000
Message-ID: <93406.c660488369@nixpkgs.nixlore.dev>
In-Reply-To: <93406@nixpkgs.nixlore.dev>
References: <93406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93406#issuecomment-660488369
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`checkInputs` is automatically included in `nativeBuildInputs` if `doCheck = true`. So maybe thats unnecessary listed twice?
