From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: 0.1.2-pre -> archived, fix build (x86_64-linux)
Date: Sun, 16 May 2021 03:25:02 +0000
Message-ID: <123106.c841759916@nixpkgs.nixlore.dev>
In-Reply-To: <123106@nixpkgs.nixlore.dev>
References: <123106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123106#issuecomment-841759916
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer The original question was whether we should remove `xcbuild` because it may become abandonware, and IMO the general answer should be "it depends". And, in this case we can't remove `xcbuild` unless we find something to replace, as many things depend on this to build.

sure, but anyone on darwin trying to build one of those packages will be met with an error, and that error has been there for the past year
