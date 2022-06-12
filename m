From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Sun, 12 Jun 2022 09:28:13 +0000
Message-ID: <176146.c1153112900@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1153112900
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried it and it worked well.

:champagne:!

> My only findings: if you get invalid xml errors in "`intermediate.xml`", you've forgot `mdDoc`.

not sure we can do anything about that, unfortunately. though what we probably could do is print a warning (error?) if a level of options is not exclusive `mdDoc` or exclusively docbook. not sure how useful that would be in the face of option merging though
