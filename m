From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klingon-piqad-hasta: Init at 203
Date: Thu, 20 Jul 2023 17:36:51 +0000
Message-ID: <151390.c1644326464@nixpkgs.nixlore.dev>
In-Reply-To: <151390@nixpkgs.nixlore.dev>
References: <151390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151390#issuecomment-1644326464
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Despite https://github.com/NixOS/nixpkgs/issues/204925#issuecomment-1341038244 , it looks like the new way to package fonts is to use unadorned fetchzip and use another derivation just to copy stuff to $out.  I've updated this PR to use the new method.
