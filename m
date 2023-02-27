From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.dde-daemon: init at 5.14.122
Date: Mon, 27 Feb 2023 09:43:00 +0000
Message-ID: <217806.c1446012227@nixpkgs.nixlore.dev>
In-Reply-To: <217806@nixpkgs.nixlore.dev>
References: <217806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217806#issuecomment-1446012227
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This package just requires really heavy patching, hopefully we can improve the situation upstream. Even in case they don't want to conform to standards like XDG, at least they can factor out the hardcoded paths into a common package, to ease patching.

dde-deamon will be deprecated in the future, (DDE plans to no longer use `go`),  it's not worth spending too much time improving this project

DDE should conform to XDG standards,  I add a patch to aviod `/run/current-system/sw/share`
