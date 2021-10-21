From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: default meta.mainProgram to pname
Date: Thu, 21 Oct 2021 16:56:48 +0000
Message-ID: <142474.c948804838@nixpkgs.nixlore.dev>
In-Reply-To: <142474@nixpkgs.nixlore.dev>
References: <142474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142474#issuecomment-948804838
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True. but I intended this to be more like changing `builtins.parseDrvName` in a non-breaking way. There is still going to be a lot of packages that needs `mainProgram` to be set, and `drv.pname` is a way better default than `builtins.parseDrvName drv.name` imo
