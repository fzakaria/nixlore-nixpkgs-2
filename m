From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity-tools: Check for /bin/sh existence before symlink
Date: Fri, 24 Jul 2020 20:42:05 +0000
Message-ID: <93082.c663725697@nixpkgs.nixlore.dev>
In-Reply-To: <93082@nixpkgs.nixlore.dev>
References: <93082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93082#issuecomment-663725697
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jbedo is this check a sane thing to do? Or will using `bashInteractive` to supply /bin/sh cause problems I'm not anticipating?
