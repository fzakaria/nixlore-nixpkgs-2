From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Fri, 04 Dec 2020 07:33:52 +0000
Message-ID: <105573.c738619783@nixpkgs.nixlore.dev>
In-Reply-To: <105573@nixpkgs.nixlore.dev>
References: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-738619783
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assertion failure is raised from here:
https://github.com/tpoechtrager/cctools-port/blob/43f32a4c61b5ba7fde011e816136c550b1b3146f/cctools/ld64/src/ld/ld.hpp#L776
I wonder if this is an issue with cctools-port, or the way we package it? Seems like an internal error.
