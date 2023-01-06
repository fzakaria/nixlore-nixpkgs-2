From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Fri, 06 Jan 2023 19:13:02 +0000
Message-ID: <209357.c1374024614@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374024614
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you have [boot.tmpOnTmpfs](https://search.nixos.org/options?channel=22.11&show=boot.tmpOnTmpfs&from=0&size=50&sort=relevance&type=packages&query=tmpfs) set, wouldn't this stop you from being able to set TMPDIR in order to make it work?
