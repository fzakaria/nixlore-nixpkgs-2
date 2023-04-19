From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-unwrapped: Apply patch for mozbz#1803016
Date: Wed, 19 Apr 2023 13:04:30 +0000
Message-ID: <227045.c1514700874@nixpkgs.nixlore.dev>
In-Reply-To: <227045@nixpkgs.nixlore.dev>
References: <227045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227045#issuecomment-1514700874
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it make sense to also backport https://hg.mozilla.org/integration/autoland/rev/ddba22b4de24 to cover other crashes caused by the wayland client log handler?

Like this patch it also is fixed in firefox 113
