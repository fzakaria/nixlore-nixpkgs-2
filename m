From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Singularity install (non-nixOS) fails to run example container
Date: Sun, 26 Dec 2021 06:29:11 +0000
Message-ID: <151916.c1001112974@nixpkgs.nixlore.dev>
In-Reply-To: <151916@nixpkgs.nixlore.dev>
References: <151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151916#issuecomment-1001112974
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cfhammill! I think this is because it's using unsquashfs from the system not nixpkgs, would you be able to test my branch?

https://github.com/jbedo/nixpkgs/tree/singularity
