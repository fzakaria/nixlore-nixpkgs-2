From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Thu, 20 Jul 2023 05:54:08 +0000
Message-ID: <244331.c1643285451@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-1643285451
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried adding http://git.savannah.gnu.org/gitweb/?p=coreutils.git;a=blobdiff_plain;f=src/cp.c;h=00a5cb813711826102e8d3c7d41cf99b4b1b656f;hp=488770a0b6e963e3c876b44e0b5bb2bee0690941;hb=c6b1fe43474b48a6bf5793e11cc1d0d6e895fdf4;hpb=7223651ad194a5868b58c1be6c7452fd3ca2f75a to the coreutils patches, doesn't seem to work
