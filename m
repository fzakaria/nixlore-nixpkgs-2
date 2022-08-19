From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anki: build with Python 3.9
Date: Fri, 19 Aug 2022 22:20:49 +0000
Message-ID: <182858.c1221132903@nixpkgs.nixlore.dev>
In-Reply-To: <182858@nixpkgs.nixlore.dev>
References: <182858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182858#issuecomment-1221132903
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've overridden this, and fixed the eval error.

I noticed that `ankisyncd` depends on `anki`, so both should use the same Python version.
