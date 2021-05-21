From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gambit: Fails to build since deterministically built gcc PR merge
Date: Fri, 21 May 2021 14:54:41 +0000
Message-ID: <123685.c846009801@nixpkgs.nixlore.dev>
In-Reply-To: <123685@nixpkgs.nixlore.dev>
References: <123685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123685#issuecomment-846009801
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc used not to be profiled on darwin:
```
-        # PGO seems to speed up compilation by gcc by ~10%, see #445 discussion
-        profiledCompiler = with stdenv; (!isDarwin && (isi686 || isx86_64));
```

so nothing should have changed in this regard (except for my dumb mistake)
