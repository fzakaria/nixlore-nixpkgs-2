From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Wed, 26 Jul 2023 12:21:11 +0000
Message-ID: <207766.c1651699424@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1651699424
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

implemented "generate a nix expression from the gclient DEPS file" solution.
Just leaving out the cipd dependencies seems to work, since they are mostly build tool binaries (ninja, gn, nodejs, jdk) which we build ourselves.
