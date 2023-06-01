From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: fix the launcher script to allow JDK 19
Date: Thu, 01 Jun 2023 02:04:30 +0000
Message-ID: <235096.c1571214920@nixpkgs.nixlore.dev>
In-Reply-To: <235096@nixpkgs.nixlore.dev>
References: <235096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235096#issuecomment-1571214920
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something got mixed up in their release process.  Upstream has commits adding 18 and 19 to the _some_ but not all of the launcher scripts on the 4.5.1 branch (7978596a, f869b3a1).  And for some reason, the released -standard.zip doesn't have the updated launcher in the root of the ZIP.  So this patch should be fine to apply.
