From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam / gtk+3 broken on master
Date: Wed, 07 Apr 2021 11:56:52 +0000
Message-ID: <118155.c814854259@nixpkgs.nixlore.dev>
In-Reply-To: <118155@nixpkgs.nixlore.dev>
References: <118155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118155#issuecomment-814854259
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I consistently get the SIGTRAP error of the test.

EDIT: And I am using x86_64. (But maybe some packages requires the 32bit version?)
EDIT2: I just checked, it is the i686 version, thanks for the clarification. The build was triggered by `wine`.
