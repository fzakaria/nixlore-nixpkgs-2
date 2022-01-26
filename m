From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colima: backport from unstable
Date: Wed, 26 Jan 2022 16:50:13 +0000
Message-ID: <156768.c1022389588@nixpkgs.nixlore.dev>
In-Reply-To: <156768@nixpkgs.nixlore.dev>
References: <156768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156768#issuecomment-1022389588
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kalbasit: even though a warning occurs on command line that `lima` greater than 0.7.4 is required and current lima is 0.7.3 (as far as I could see), it works running a `hello-world` container.

Thank you for checking @aaschmid. Since a warning is issued, I went ahead and ported over the two commits on master for lima. I don't think it's a good experience for users of the stable tree to get warnings about incompatible versions, plus the authors deemed an update is required.
