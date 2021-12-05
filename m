From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP remove Python 2 packages
Date: Sun, 05 Dec 2021 08:20:00 +0000
Message-ID: <148669.c986186323@nixpkgs.nixlore.dev>
In-Reply-To: <148669@nixpkgs.nixlore.dev>
References: <148669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148669#issuecomment-986186323
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the motivation for dropping pypy2? Unlike CPython2 it is maintained upstream and is likely to be maintained indefinitely.

Moreover, we should just switch python2 stuff to pypy2 if it seems to start like.
