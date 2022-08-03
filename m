From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Wed, 03 Aug 2022 09:27:13 +0000
Message-ID: <184978.c1203706912@nixpkgs.nixlore.dev>
In-Reply-To: <184978@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#issuecomment-1203706912
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've gone and hard coded the git commit.

We don't hard code git commit because bot updates won't update it unless the package has an update script that handles it. 
I'd suggest leaving the git commit out unless you want to make an update script.

> I do not know of a way to reference a GitHub tagged revision, and then be able to reference the resulting git _commit_. Perhaps there is a trick I am missing.

Would be useful indeed. But I don't have this answer for you.
