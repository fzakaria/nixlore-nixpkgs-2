From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Mon, 26 Jun 2023 15:29:46 +0000
Message-ID: <239487.c1607724709@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1607724709
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@padhia  `qttools` should be `nativeBuildInputs`,   set `strictDeps=true` can prevent qttools from being recognized as a runtime dependency

@NickCao https://github.com/NixOS/nixpkgs/pull/239781 the pull request to disable clang-based c++ parser by default
