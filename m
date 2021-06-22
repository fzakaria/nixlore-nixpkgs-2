From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Tue, 22 Jun 2021 23:57:48 +0000
Message-ID: <127736.c866413466@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-866413466
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did not work. on strict errexit, adding `|| false` still generated the exit code 1 and made the thing fail.
I guess that the `type  -p` can't be used here. I'm trying `test -e` which is to test if a file exists (I thought it was to test if a variable exists).
