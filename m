From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pjsip: add pythonSupport option
Date: Wed, 01 Feb 2023 21:21:03 +0000
Message-ID: <214011.c1412741500@nixpkgs.nixlore.dev>
In-Reply-To: <214011@nixpkgs.nixlore.dev>
References: <214011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214011#issuecomment-1412741500
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's a good point. I have looked into building the python package on its own, but it relies on other parts of pjprojects build and private header files. I'll look into this again to see whether there are ways to make a separate python derivation without rebuilding pjproject as well.
