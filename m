From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_coq=5F8=5F14:_8.14.0_=E2=86=92_8.14.1?=
Date: Wed, 01 Dec 2021 13:38:20 +0000
Message-ID: <147249.c983650084@nixpkgs.nixlore.dev>
In-Reply-To: <147249@nixpkgs.nixlore.dev>
References: <147249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147249#issuecomment-983650084
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the issue with SerAPI for Coq 8.14? Could we have updated it to 8.14.0+0.14.0 (see latest version at https://opam.ocaml.org/packages/coq-serapi/) instead of removing it? SerAPI is essential for Alectryon users, so removing it for a given version of Coq means that Alectryon won't be usable anymore for this version of Coq for all these users if they update nixpkgs (e.g. https://github.com/coq-community/hydra-battles).
