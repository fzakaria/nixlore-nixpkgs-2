From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LLVM 10,11,12,13,14: add enableZ3 argument
Date: Tue, 15 Mar 2022 12:09:03 +0000
Message-ID: <163314.c1067912540@nixpkgs.nixlore.dev>
In-Reply-To: <163314@nixpkgs.nixlore.dev>
References: <163314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163314#issuecomment-1067912540
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peperunas No this isn't just about cross, but also about native Darwin boostrapping. Please make the new feature *off* by default, so this is not a mass rebuild. Then we can merge it and *separately* decide when it is safe to turn on.
