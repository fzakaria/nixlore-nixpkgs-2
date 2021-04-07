From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Wed, 07 Apr 2021 19:40:54 +0000
Message-ID: <118155.c815175650@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-815175650
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless something is pulling 32bit packages...

buildFHSUserEnv has a `multiPkgs` argument, which will build both 64 and 32 bit versions of everything defined. This was done because many games require 32bit versions of some libraries to be available.

EDIT: english may be my first language, but may as well be my second
