From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Multiple perl packages
Date: Wed, 25 Aug 2021 14:45:17 +0000
Message-ID: <133753.c905566118@nixpkgs.nixlore.dev>
In-Reply-To: <133753@nixpkgs.nixlore.dev>
References: <133753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133753#issuecomment-905566118
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wasnt sure what the correct approach was for the modules that upstream stopped supporting [..] 

It's OK in my opinion to include the MongoDB modules (even if they are unfortunately EOL'ed) similar to [other distributions](https://repology.org/project/perl:mongodb/versions). 

> Is there a criteria for adding Perl packages that I should keep in mind?

The convention is that perl packages are the latest version, and is sourced from CPAN - but there are exceptions of course.
