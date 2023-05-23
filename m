From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: keep kernel config after build
Date: Tue, 23 May 2023 12:17:29 +0000
Message-ID: <232859.c1559179075@nixpkgs.nixlore.dev>
In-Reply-To: <232859@nixpkgs.nixlore.dev>
References: <232859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232859#issuecomment-1559179075
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we need this, Nixpkgs kernels have their configurations embedded into them.  You can see it by running scripts/extract-ikconfig on the kernel image.
