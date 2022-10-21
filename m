From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Fri, 21 Oct 2022 01:10:36 +0000
Message-ID: <196940.c1286331912@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1286331912
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It require the deriver file 😅I will find a solution, will try to generate a command from name inside `builtins.attrNames rPackages`. Still it doesn't block the associated PR.
