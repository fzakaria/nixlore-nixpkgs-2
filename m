From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mate-utils pulls inkscape to the system
Date: Thu, 10 Mar 2022 19:55:29 +0000
Message-ID: <163590.c1064447036@nixpkgs.nixlore.dev>
In-Reply-To: <163590@nixpkgs.nixlore.dev>
References: <163590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163590#issuecomment-1064447036
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the derivation it appears in `nativeBuildInputs`, making it a build dependence.

Probably the fact that it is mentioned in the binary wrappers created by `wrapGAppsHook` has the consequence of turning it into a runtime dependence.
