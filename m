From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Thu, 02 Jun 2022 04:05:11 +0000
Message-ID: <175510.c1144412031@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1144412031
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah okay, that makes sense then. So then maybe the only sane fix is simply not to package the components into different outputs at all? The downside is that this would probably have tree-wide reprocussions. I'm not sure how deep the problem reaches in other parts of nixpkgs, but if they reach far enough, perhaps it would simplify maintenance of all the qt infrastructure.

In any case, I think I can at least make the current hack more acceptable for the purposes of this package.
