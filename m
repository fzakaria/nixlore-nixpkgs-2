From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/setup.sh: fix consumeEntire in bash5
Date: Mon, 02 Aug 2021 03:25:52 +0000
Message-ID: <108101.c890684044@nixpkgs.nixlore.dev>
In-Reply-To: <108101@nixpkgs.nixlore.dev>
References: <108101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108101#issuecomment-890684044
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the explanation!
I'm trying out the solution you suggested with the `-d ''`

The idea behind the nullbyte thing is that perhaps there are hooks provided by users which might contain a null byte ? 
Is that correct?
On a first look it seemed to me that we are only getting the input from files that we know about, I couldn't figure out in which case there could be a null byte.
