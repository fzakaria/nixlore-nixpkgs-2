From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-ultimate: add zlib fhs
Date: Fri, 31 Jul 2020 08:10:38 +0000
Message-ID: <93832.c666995290@nixpkgs.nixlore.dev>
In-Reply-To: <93832@nixpkgs.nixlore.dev>
References: <93832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93832#issuecomment-666995290
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adding zlib to LD_LIBRARY_PATH..

This should be avoid as I believe it will override the existing ld path. Probably not too much of a concern with just zlib, but should probably be avoided.
