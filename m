From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: breitbandmessung build fails due to missing command: autoPatchelfFile
Date: Mon, 28 Mar 2022 14:44:01 +0000
Message-ID: <166086.c1080745306@nixpkgs.nixlore.dev>
In-Reply-To: <166086@nixpkgs.nixlore.dev>
References: <166086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166086#issuecomment-1080745306
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not seem like `breitbandmessung` is a nixpkgs thing. I guess that is why I missed such a use case when refactoring. You should not really be using that function. You should let autoPatchelf find the right things to do for you in the whole file tree. There are plenty of examples, sometimes quite involved, of the expected usage of autopatchelfhook in nixpkgs. Still willing to have a look if you point me to the sources of breitbandmessung.
