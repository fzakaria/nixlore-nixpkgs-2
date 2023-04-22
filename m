From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/generators: add toLua/mkLuaInline
Date: Sat, 22 Apr 2023 23:50:48 +0000
Message-ID: <225496.c1518898375@nixpkgs.nixlore.dev>
In-Reply-To: <225496@nixpkgs.nixlore.dev>
References: <225496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225496#issuecomment-1518898375
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for suggestion on tests. Was able to catch use of wrong `toJSON` (from generators) rather than from `builtins`.
And thank you for suggestion trying re-factoring `generateLuarocksConfig`. See https://github.com/NixOS/nixpkgs/pull/227714 for results of re-factoring.
