From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: switch to version 9 for darwin
Date: Sat, 30 Oct 2021 21:57:57 +0000
Message-ID: <143800.c955598980@nixpkgs.nixlore.dev>
In-Reply-To: <143800@nixpkgs.nixlore.dev>
References: <143800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143800#issuecomment-955598980
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 the original issue was that the resulting rust binaries had the wrong binary format and couldn't be executed. With the coreutils fix, this doesn't happen anymore (this is what was tested in this PR).
