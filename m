From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxedo-keyboard: set it as broken for kernel <= 5.4
Date: Sat, 15 Jul 2023 06:02:32 +0000
Message-ID: <243594.c1636678047@nixpkgs.nixlore.dev>
In-Reply-To: <243594@nixpkgs.nixlore.dev>
References: <243594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243594#issuecomment-1636678047
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives `.meta.broken == true` on < 5.4, not <= 5.4.
