From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 20:33:11 +0000
Message-ID: <109461.c761182938@nixpkgs.nixlore.dev>
In-Reply-To: <109461@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#issuecomment-761182938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm honestly much better off just committing to master, like I usually do.

If we take anything away from this than that you stop this behavior. It is not acceptable to push something to master except if it is an emergency fix. You have a pretty high chance to break evaluation or introduce something with a broken hash or a package that is buggy. I honestly care less about the later and more about the first because broken master stops basically the entire CI and causes headaches for a lot of people.

Also I suggested you some drive by whitespace changes which I am probably not even going to check if you just mark them as resolved.
