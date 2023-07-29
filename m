From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: removed unneeded make configure invocation and build inputs
Date: Sat, 29 Jul 2023 11:34:42 +0000
Message-ID: <233765.c1656710412@nixpkgs.nixlore.dev>
In-Reply-To: <233765@nixpkgs.nixlore.dev>
References: <233765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233765#issuecomment-1656710412
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release tarballs are not raw sources, instead they are preprocessed by autoconf/libtool... to generate the configure scripts. You may compare the content of the release tarballs and the git checkout to see the difference.
