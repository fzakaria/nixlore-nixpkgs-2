From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: add buildDartApp, for Dart build support
Date: Fri, 07 Apr 2023 17:53:22 +0000
Message-ID: <225182.c1500505481@nixpkgs.nixlore.dev>
In-Reply-To: <225182@nixpkgs.nixlore.dev>
References: <225182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225182#issuecomment-1500505481
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flafydev has since enlightened me that this is probably a bad idea because
- it is tedious to resolve transitive (downstream) dependencies
- you have to do something about constrainrs
