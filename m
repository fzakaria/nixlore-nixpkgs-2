From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: don't inherit build hooks when building go-modules
Date: Sat, 08 Apr 2023 23:43:44 +0000
Message-ID: <225349.c1500998802@nixpkgs.nixlore.dev>
In-Reply-To: <225349@nixpkgs.nixlore.dev>
References: <225349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225349#issuecomment-1500998802
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked PR as a draft because I'm not totally sure if this will affect other packages' go-modules derivations. I presume almost no packages will need further patching. In any case it may be better to review the changes before sprinting over go packages with hooks.
