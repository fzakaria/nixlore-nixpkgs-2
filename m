From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openresty: disable perl module by default
Date: Wed, 03 Jun 2020 22:57:53 +0000
Message-ID: <89344.c638503683@nixpkgs.nixlore.dev>
In-Reply-To: <89344@nixpkgs.nixlore.dev>
References: <89344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89344#issuecomment-638503683
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, if it was about `openresty`, wouldn't passing it `perl=null;` make more sense? The segfault might indeed motivate making the most frequent no-Perl mode the default, but then the description should be talking about this point of view and not just about openresty
