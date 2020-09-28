From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chruby-fish: init at 0.8.2
Date: Mon, 28 Sep 2020 11:25:12 +0000
Message-ID: <94345.c699947159@nixpkgs.nixlore.dev>
In-Reply-To: <94345@nixpkgs.nixlore.dev>
References: <94345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94345#issuecomment-699947159
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for everything you've already been through to merge the stuff

~~E.g can do sed -i 's\chruby\${chruby}/bin/chruby\'.~~

Initially I thought that's an utility which uses chruby as a dependency, but turns out that's more of a shell extension. So probably you don't even need to do that. I will pull PR in a sec and poke around a bit.
