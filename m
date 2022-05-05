From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapProgram should not move script files. instead, patch shebang lines
Date: Thu, 05 May 2022 23:29:20 +0000
Message-ID: <171689.c1119136919@nixpkgs.nixlore.dev>
In-Reply-To: <171689@nixpkgs.nixlore.dev>
References: <171689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171689#issuecomment-1119136919
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dupe of https://github.com/NixOS/nixpkgs/issues/150841 https://github.com/NixOS/nixpkgs/issues/144981 https://github.com/NixOS/nixpkgs/issues/142674 and others

`makeBinaryWrapper` fixes many of the cases including the darwin issue

now we just need to switch various places to using it

see https://github.com/NixOS/nixpkgs/issues?q=makeBinaryWrapper
