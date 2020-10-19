From: "pickfire" <pickfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk+: refactor name
Date: Mon, 19 Oct 2020 16:25:58 +0000
Message-ID: <100947.c712281508@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947#issuecomment-712281508
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I am trying to check `gtk.pname == gtk3.pname` but it will fail when users pass in `gtk2` as `gtk` since `pname` is not there, also I can't do `gtk == gtk2` since the other stuff may change so matching on `pname` is the best idea, I also don't want to get the version involved such that I cannot use name.

@7c6f434c I did the method you mentioned and the hash is still the same but @jtojnar say rebuild is not an issue so maybe I can make that change only when it is needed.
