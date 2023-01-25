From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update-users-groups.pl malformed JSON string, neither array, object, number, string or atom, at character offset 0
Date: Wed, 25 Jan 2023 17:30:50 +0000
Message-ID: <126971.c1403983187@nixpkgs.nixlore.dev>
In-Reply-To: <126971@nixpkgs.nixlore.dev>
References: <126971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126971#issuecomment-1403983187
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue of `malformed JSON string`, solved by deleting files:
* /var/lib/nixos/gid-map
* /var/lib/nixos/uid-map

And rebuilding NixOS.
