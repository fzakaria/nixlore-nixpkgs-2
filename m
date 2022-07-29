From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 29 Jul 2022 09:44:20 +0000
Message-ID: <176557.rc933062904@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc932754110@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc932754110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r933062904
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -643,7 +643,7 @@ Here are examples of package tests:

I would agree that this aspect is at the interface between NixOS and Nixpkgs, but the _use case_ is entirely Nixpkgs-specific.
Package tests are a Nixpkgs concept. The implementation of such tests is quite often done by referring to NixOS tests, but that does not make them NixOS-specific. The focus is 1. the basics of linking those tests up, 2. dealing with version matrixes, which would otherwise make NixOS tests unsuitable.
I'm not entirely opposed to moving this, but it seems arbitrary. Did I miss something?
