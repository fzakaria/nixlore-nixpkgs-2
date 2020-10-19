From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc references /etc
Date: Mon, 19 Oct 2020 10:37:57 +0000
Message-ID: <101038.c712018839@nixpkgs.nixlore.dev>
In-Reply-To: <101038@nixpkgs.nixlore.dev>
References: <101038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101038#issuecomment-712018839
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is intended behavior. We can't use e.g. `$out/etc` since then it would be impossible to change these configuration files without rebuilding the entire system. It would be nice if they could be overriden at runtime using an environment variable though.
