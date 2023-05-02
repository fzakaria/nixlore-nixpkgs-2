From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: detect and report erroneous diamond dependency
Date: Tue, 02 May 2023 17:48:32 +0000
Message-ID: <215496.c1531893683@nixpkgs.nixlore.dev>
In-Reply-To: <215496@nixpkgs.nixlore.dev>
References: <215496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215496#issuecomment-1531893683
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to let `D` be a path instead of a function or a set. It seems that the module system can deduplicate a module that is a path but cannot deduplicate it if it is a function or a set.
