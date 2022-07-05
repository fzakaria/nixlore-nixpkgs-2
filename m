From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slurm: move perl to nativeBuildInputs
Date: Tue, 05 Jul 2022 15:23:54 +0000
Message-ID: <180108.c1175189084@nixpkgs.nixlore.dev>
In-Reply-To: <180108@nixpkgs.nixlore.dev>
References: <180108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180108#issuecomment-1175189084
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This modification seems to break tests?

strictDeps seems to have messed up the configure process.
