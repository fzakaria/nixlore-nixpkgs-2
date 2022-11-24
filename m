From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyan: init at 0.2.0
Date: Thu, 24 Nov 2022 19:39:44 +0000
Message-ID: <202714.c1326796741@nixpkgs.nixlore.dev>
In-Reply-To: <202714@nixpkgs.nixlore.dev>
References: <202714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202714#issuecomment-1326796741
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great catch! Yes, it is possible to modify this pull request.

In your local checkout, fix the indentation style.

Then run `git commit -a --amend`. This will change your commit; but this pull request is not yet updated.

Finally run `git push --force-with-lease`. This will push the changed commit to GitHub and this pull request will update accordingly. The "force" is required because usually it is mistake to "rewrite history". However in this typofix situation it is perfectly acceptable and in fact best practice.

Do let me know in case there are any problems with this procedure :-)
