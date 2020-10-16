From: "rsynnest" <rsynnest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Fri, 16 Oct 2020 08:04:57 +0000
Message-ID: <93327.c709893873@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-709893873
X-GitHub-Login: rsynnest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to the topic of discussion, to me, this version history feature seems like a worthwhile addition. Communities like Ruby, Python, etc. provide dozens of versions going back decades, despite the fact they are no longer maintained, so why not Nix? The popularity of tools like nvm, pyenv, etc shows there is a clear user demand, and I think Nix is uniquely capable of offering a clean solution to this common user problem. 

@jeff-hykin 's proposal of a database tracking versions seems like a good approach to an up-to-date metadata service like this. This seems like it would be a good fit for integrating into [NixOS Search](https://search.nixos.org/packagesmetadata).

Guix has some similar tooling setup for browsing [past versions of packages](http://data.guix.gnu.org/repository/1/branch/master/package/ruby) and even [comparing derivations across versions](http://data.guix.gnu.org/compare/derivation?base_derivation=/gnu/store/2l3wgnfq186k6m28f9v4zz2v3vvw4ldi-ruby-2.6.5.drv&target_derivation=/gnu/store/a49cqzgnx3jd8i4sxzij9iiyhi6slyl3-ruby-2.7.1.drv). Perhaps this upcoming RFC could borrow from there or reach out for tips? Judging by [their README](https://git.savannah.gnu.org/cgit/guix/data-service.git/tree/README) they are doing something very similar to what @jeff-hykin is proposing.
