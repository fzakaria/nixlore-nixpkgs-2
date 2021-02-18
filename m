From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: precompile all trampolines
Date: Thu, 18 Feb 2021 19:17:45 +0000
Message-ID: <113592.c781575987@nixpkgs.nixlore.dev>
In-Reply-To: <113592@nixpkgs.nixlore.dev>
References: <113592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113592#issuecomment-781575987
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build failed for me with,
```
emacs: emacs: Trying to load incoherent dumped eln file /build/source/native-lisp/28.0.50-d62dbcae/georgian-8daa6ed6-12e39745.eln
```

I am probably using a different commit of the emacs overlay (rev `ee268d7ce7a1f659be7136f82014feaa4b832dfc`).
