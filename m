From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Fri, 07 Apr 2023 06:28:50 +0000
Message-ID: <225044.c1499984440@nixpkgs.nixlore.dev>
In-Reply-To: <225044@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#issuecomment-1499984440
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Explicitly setting `duneVersion = "2";` just creates technical dept.

So new guideline are: use duneVersion only if different than default ? So using duneVersion = "1" or "3" is fine. And when we will change default version "1" and "2" will be fine ?
