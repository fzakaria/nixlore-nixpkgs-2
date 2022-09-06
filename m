From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] emacs: use withPgtk option more
Date: Tue, 06 Sep 2022 01:52:17 +0000
Message-ID: <189939.c1237575799@nixpkgs.nixlore.dev>
In-Reply-To: <189939@nixpkgs.nixlore.dev>
References: <189939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189939#issuecomment-1237575799
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There was a conflict; in this cherry-picked version of the commit, withGTK3 now has its default value of true unchanged, whereas in the commit on master branch, withGTK3 had its previous value of false changed to withPgtk. I think this is a reasonable resolution to the conflict, but let me know if you believe otherwise.

LGTM!

I don't understand why this is causing Darwin rebuilds? Any ideas?
