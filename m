From: "erikkrieg" <erikkrieg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: po4a on Darwin
Date: Thu, 08 Jun 2023 12:53:28 +0000
Message-ID: <236560.c1582528584@nixpkgs.nixlore.dev>
In-Reply-To: <236560@nixpkgs.nixlore.dev>
References: <236560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236560#issuecomment-1582528584
X-GitHub-Login: erikkrieg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were two changes made to `util-linux` between when unstable worked on Darwin and then broke. I didn't see any changes to po4a. Should I have been looking at the [history for whole the perl-modules dir](https://github.com/NixOS/nixpkgs/commits/master/pkgs/development/perl-modules)?
