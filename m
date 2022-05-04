From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.nbclient` does not work: `import nbclient` fails
Date: Wed, 04 May 2022 20:04:25 +0000
Message-ID: <171493.c1117835587@nixpkgs.nixlore.dev>
In-Reply-To: <171493@nixpkgs.nixlore.dev>
References: <171493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171493#issuecomment-1117835587
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We check whether a version already exists when both are installed, not when installing the second. I consider this a bug in pip, but since the use case (installing in different prefixes) is so rare, we should maybe not bother them with it.
