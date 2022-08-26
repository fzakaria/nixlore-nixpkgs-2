From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: support strings with absolute paths in `disabledModules`
Date: Fri, 26 Aug 2022 12:29:15 +0000
Message-ID: <188289.c1228428584@nixpkgs.nixlore.dev>
In-Reply-To: <188289@nixpkgs.nixlore.dev>
References: <188289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188289#issuecomment-1228428584
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea.
Please add a test case in `lib/tests/modules.sh`.

I think we'll also want to support modules that have a `key` attr at some point. A little trickier, but seems feasible. Not something you have to do now, unless you feel like it. I think you'd have to invoke the module with `specialArgs` and `throw (msg attrName)` values for the `functionArgs` of the module.
