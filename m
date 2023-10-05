From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_transformers_4.33.2_=E2=86=92_4.34.0?=
Date: Thu, 05 Oct 2023 13:32:23 +0000
Message-ID: <259167.c1748908841@nixpkgs.nixlore.dev>
In-Reply-To: <259167@nixpkgs.nixlore.dev>
References: <259167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259167#issuecomment-1748908841
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating `transformers` requires updating `tokenizers` together with the `Cargo.lock` file. So applying `nix-update` is not sufficient.
