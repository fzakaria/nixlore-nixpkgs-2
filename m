From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.17.0 -> 0.18.0
Date: Sat, 30 Sep 2023 02:09:12 +0000
Message-ID: <255073.c1741630489@nixpkgs.nixlore.dev>
In-Reply-To: <255073@nixpkgs.nixlore.dev>
References: <255073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255073#issuecomment-1741630489
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Hm well there is currently no mainProgram there now?  It seems OK to leave it out

The only thing that has changed about the Python tarball recently is that it has a `ysh` symlink instead of `oil`, to reflect the new renaming

So I guess  I would test if `ysh -c 'echo hi'` works with this package, as a sanity check

and `osh -c 'echo hi'`

---

I think it's confusing that it's called `oil` -- is Oil  osh or ysh?    So I think picking a default just adds to confusion

It makes sense for people to just pick osh or ysh explicitly, based on what they want
