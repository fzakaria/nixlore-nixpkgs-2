From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: php.composer (with xml extension)
Date: Mon, 18 Sep 2023 11:29:24 +0000
Message-ID: <255860.c1723220899@nixpkgs.nixlore.dev>
In-Reply-To: <255860@nixpkgs.nixlore.dev>
References: <255860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255860#issuecomment-1723220899
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixpkgs stable this works and on unstable it breaks (probably because of the new builder).
There is some backward incompatible change that lead to this breakage.

Maybe it should not be possible to pick `xml` in the first place if it leads to a failure?
