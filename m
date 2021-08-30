From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lua updater: support in-repo rockspecs
Date: Mon, 30 Aug 2021 23:26:43 +0000
Message-ID: <134336.c908776097@nixpkgs.nixlore.dev>
In-Reply-To: <134336@nixpkgs.nixlore.dev>
References: <134336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134336#issuecomment-908776097
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed ansicolors/luadoc/ltermbox since those were posing problems and seem unused / unmaintained anyway.
I've removed src.rock support to simplify the code (how ironic since that was the first thing supported). It's now possible to reference the rockspec in a fetch archive directly.
