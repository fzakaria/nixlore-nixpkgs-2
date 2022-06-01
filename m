From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/46] ocamlPackages.*: huge update because everything is linked, send help
Date: Wed, 01 Jun 2022 10:55:45 +0000
Message-ID: <165661.c1143449851@nixpkgs.nixlore.dev>
In-Reply-To: <165661@nixpkgs.nixlore.dev>
References: <165661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165661#issuecomment-1143449851
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR got a bit out of hand, I started updating ringo and then had to fix some packages which lead me to have to fix more packages.

I'm not sure how to handle such a large PR as this honestly and I'm not sure each commit builds on it's own or if that is even possible.

We *might* be able to slice it for updates related to `cstruct` and updates related to `cmdliner` but some of the packages most likely needs both changes.

cc @vbgl and @sternenseemann since you're the maintainers of most of the updated packages.
