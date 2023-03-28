From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: allow substitutions and remote building.
Date: Tue, 28 Mar 2023 12:22:39 +0000
Message-ID: <222136.c1486788803@nixpkgs.nixlore.dev>
In-Reply-To: <222136@nixpkgs.nixlore.dev>
References: <222136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222136#issuecomment-1486788803
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewhamon This doesn't actually need to target staging, `ofborg` suggested so b/c when you forgot the `inherit` you changed everything that used `writeText`.

Please re-target to master, being careful not to create a mega-ping 😄
