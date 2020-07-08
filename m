From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mario: init at version 0.0.155
Date: Wed, 08 Jul 2020 18:53:11 +0000
Message-ID: <90695.c655695075@nixpkgs.nixlore.dev>
In-Reply-To: <90695@nixpkgs.nixlore.dev>
References: <90695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90695#issuecomment-655695075
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not much of a fan of the 2100 line lock file, which also requires pulling >200 sources.

I would prefer for this to be tranlated into a normal `buildPythonApplication` and re-use as much of the existing python-nix packages
