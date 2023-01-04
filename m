From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ov: init at 0.13.0
Date: Wed, 04 Jan 2023 18:03:29 +0000
Message-ID: <209034.c1371250971@nixpkgs.nixlore.dev>
In-Reply-To: <209034@nixpkgs.nixlore.dev>
References: <209034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209034#issuecomment-1371250971
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you please consider installing README.md and less.yaml?
> 
> What would be a good canonical location for those?

For readme it would be `$out/share/doc/$name/README.md`. I would convert it to README.html, too (`pandoc -s`).
For sample config file some people put it also into `$out/share/doc/$name`, some put it into `$out/etc`. I like first more.

Also, add `outputs = [ "out" "doc" ]`. This way documentation can be installed separately.
