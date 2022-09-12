From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Mon, 12 Sep 2022 00:41:45 +0000
Message-ID: <172009.c1243085896@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#issuecomment-1243085896
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks to @Et7f3 and @kfiz we now should have all mongodb versions in tree building (with exception being the v6.x per https://github.com/NixOS/nixpkgs/pull/190548#issuecomment-1242796859) in Darwin, thanks a lot!

Now, I think we should merge PR https://github.com/NixOS/nixpkgs/pull/190548 first and then focus on this one with all needed decisions, that include:

- Fix all builds on Linux
- Chose what, when and how to deprecate EOL Mongo versions
- Changelog
- Fix conflicts
- Release update (if any)
- Refactors (if any)

This PR is also a little bit old and big, if needed we can split it in multiples, each one addressing some of the above points.
