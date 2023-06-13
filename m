From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add `gettext` to nativeBuildInputs
Date: Tue, 13 Jun 2023 01:52:36 +0000
Message-ID: <237406.c1588394806@nixpkgs.nixlore.dev>
In-Reply-To: <237406@nixpkgs.nixlore.dev>
References: <237406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237406#issuecomment-1588394806
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it still required in `buildInputs`? We should also double check the use of `perl` and preferably set `strictDeps`.
