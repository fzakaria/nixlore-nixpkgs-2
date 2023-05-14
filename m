From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mox: init at 0.0.5
Date: Sun, 14 May 2023 08:27:35 +0000
Message-ID: <230406.c1546840499@nixpkgs.nixlore.dev>
In-Reply-To: <230406@nixpkgs.nixlore.dev>
References: <230406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230406#issuecomment-1546840499
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what is a proper way to set version, I thought `"-X github.com/mjl-/mox/moxvar.Version=${version}"` should work, but it doesn't. Maybe we need something like https://github.com/NixOS/nixpkgs/commit/d2e710716a75a4e48ab86333f2c1766b07421c86.
