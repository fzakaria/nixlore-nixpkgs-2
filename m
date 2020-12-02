From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Wed, 02 Dec 2020 13:49:35 +0000
Message-ID: <104401.c737241487@nixpkgs.nixlore.dev>
In-Reply-To: <104401@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#issuecomment-737241487
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lifted to the top level because most users will probably use the cli tool

however, the tool will import the Python code one wrote which imports other modules. 

I think its a bad idea to expose this one as top-level attribute and think that it should always be considered as part of a Python environment that has all the modules that one uses in a staticjinja project. Or are you saying one *never* uses additional Python libraries with staticjinja?
