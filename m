From: "samrose" <samrose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim: YouCompleteMe autocompletion fails for Golang
Date: Tue, 17 May 2022 15:06:47 +0000
Message-ID: <104664.c1128987964@nixpkgs.nixlore.dev>
In-Reply-To: <104664@nixpkgs.nixlore.dev>
References: <104664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104664#issuecomment-1128987964
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is related to #83977 where  @ryneeverett  wrote:

> I believe the issue is the library is not added to the PYTHONPATH because ycmd is built with the generic mkDerivation rather than buildPythonPackage.
