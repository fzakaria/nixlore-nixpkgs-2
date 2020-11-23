From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: http -> https
Date: Mon, 23 Nov 2020 05:11:48 +0000
Message-ID: <104507.c731929981@nixpkgs.nixlore.dev>
In-Reply-To: <104507@nixpkgs.nixlore.dev>
References: <104507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104507#issuecomment-731929981
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchurl` ignores certificate errors. It relies on the supplied sha256 hash for validation.

That being said, I still prefer https by default. Http links lying around are, at best, basically the same, and at worst, a footgun.
