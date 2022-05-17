From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Tue, 17 May 2022 11:45:05 +0000
Message-ID: <168826.c1128767715@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1128767715
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I'm fairly confident the only remaining problems are things on hardware that need to be fixed upstream.
libffi: tests need to be fixed for riscv upstream.
zstd: contrib building needs to be fixed for riscv upstream. (pzstd linker error) 
nlohmann_json: tests need to be fixed for riscv upstream.
aws-sdk-cpp: tests need to be fixed for riscv upstream. (linker error)
