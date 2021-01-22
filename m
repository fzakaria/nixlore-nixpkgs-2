From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Fri, 22 Jan 2021 22:32:01 +0000
Message-ID: <110442.c765722432@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-765722432
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not consider having `parseDrvName` results match `pname` and `version` necessary. Ideally, we would deprecate this function in favour of `lib.getName` and `lib.getVersion`.

We need unstable or some other tag so that repology can filter it out easily.
