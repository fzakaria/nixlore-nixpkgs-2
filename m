From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.mkDerivation: add option to only propagate known pkgConfigModules
Date: Tue, 08 Aug 2023 09:56:56 +0000
Message-ID: <247760.c1669304835@nixpkgs.nixlore.dev>
In-Reply-To: <247760@nixpkgs.nixlore.dev>
References: <247760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247760#issuecomment-1669304835
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn You also need to make sure the packages which we need to propagate from have the annotation, i.e. `pango` in this case (after that, new errors crop up).  I have collected some of your and some new annotations into #247907. That gets rid of the libthai/pango error, but a new one crops up after that (which is likely also fixable).
