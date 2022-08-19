From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repeated use of `moduleType` or `(extendModules foo).type` in `attrsOf` can not use the `name` parameter.
Date: Fri, 19 Aug 2022 12:23:49 +0000
Message-ID: <177564.c1220612939@nixpkgs.nixlore.dev>
In-Reply-To: <177564@nixpkgs.nixlore.dev>
References: <177564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177564#issuecomment-1220612939
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`attrsOf (attrsOf x)` seems like an antipattern limiting extensibility at the `attrsOf` (once) level.
