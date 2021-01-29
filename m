From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] modules-closure.sh: rewrite to use modinfo + small rust program
Date: Fri, 29 Jan 2021 17:40:57 +0000
Message-ID: <109094.c769947972@nixpkgs.nixlore.dev>
In-Reply-To: <109094@nixpkgs.nixlore.dev>
References: <109094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109094#issuecomment-769947972
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrt. cross compiling, am I correct that putting the rust helper in a proper package and using `buildRustPackage` will fix the issue (then I will just do that)?
