From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libidn: 1.36 -> 1.37
Date: Tue, 18 May 2021 08:31:51 +0000
Message-ID: <123330.c842970855@nixpkgs.nixlore.dev>
In-Reply-To: <123330@nixpkgs.nixlore.dev>
References: <123330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123330#issuecomment-842970855
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have done the changes as requested.

I have also re-enabled tests that where disabled for ages (there where report of test failure with gcc-7), and build it successfully. I however have not been able to test the build on darwin (no box available), I’ll see if hydra reports an error.

I have also added myself as maintainer as the package was maintainer-less.
