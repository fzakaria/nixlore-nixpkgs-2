From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Fri, 06 Jan 2023 18:59:32 +0000
Message-ID: <209357.c1374012372@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374012372
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually do `TMPDIR=/tmp pkgs/development/tools/omnisharp-roslyn/updater.sh`

I'm all for making it less error-prone, but is there a justification for ignoring $TMPDIR in favour of /tmp?  Like, is it common to use /tmp explicitly for large things?
