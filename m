From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.cupy is broken
Date: Sat, 22 Oct 2022 01:43:47 +0000
Message-ID: <197073.c1287575946@nixpkgs.nixlore.dev>
In-Reply-To: <197073@nixpkgs.nixlore.dev>
References: <197073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197073#issuecomment-1287575946
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the cause is an outdated version of cutensor. It appears cupy is the only dependent of that so hopefully an upgrade is simple. I am working on a patch now.
