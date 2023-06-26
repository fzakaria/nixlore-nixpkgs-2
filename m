From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qalculate-qt pulls in a lot of run-time dependencies
Date: Mon, 26 Jun 2023 15:31:59 +0000
Message-ID: <239487.c1607728145@nixpkgs.nixlore.dev>
In-Reply-To: <239487@nixpkgs.nixlore.dev>
References: <239487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239487#issuecomment-1607728145
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @padhia `qttools` should be `nativeBuildInputs`, set `strictDeps=true` can prevent qttools from being recognized as a runtime dependency

If that helps, maybe https://github.com/NixOS/nixpkgs/pull/239781 is no longer necessary?
