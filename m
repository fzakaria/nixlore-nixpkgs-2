From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Fri, 06 Jan 2023 19:06:24 +0000
Message-ID: <209357.c1374018702@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374018702
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Like, is it common to use /tmp explicitly for large things?

Yes, exactly. POSIX guarantees that `/tmp` exists. `TMPDIR` can't be relied on for very large files.
