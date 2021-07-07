From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 07 Jul 2021 06:25:03 +0000
Message-ID: <127736.r700608173@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#pullrequestreview-700608173
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(author of Oil here)

I realize this is already merged, but I just saw it and figured I would make some comments.  Feel free to ignore them :)

To be honest I find the commit description misleading, because it feels like 90% of the changes have nothing to do with making it run under OSH?  The changes I see that Oil probably won't run are:

- the `export FOO+=` one.  
- the `local -ri` changes

Other changes seem to have more to do with ShellCheck than OSH?  And just misc style changes like changing `[` to `[[` (which I generally agree with, but not really related to OSH).

ShellCheck and OSH are mostly complementary, but for my own edification and that of future OSH users/migrators, I would have liked to see the two groups of changes separated.  Personally I would be scared to make all these foundational changes to what looks like fairly fundamental code in one big bunch, but you know the code better than I !
