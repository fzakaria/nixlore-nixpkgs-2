From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thrift: 0.18.0 -> 0.18.1
Date: Mon, 07 Aug 2023 00:48:53 +0000
Message-ID: <242232.c1667030600@nixpkgs.nixlore.dev>
In-Reply-To: <242232@nixpkgs.nixlore.dev>
References: <242232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242232#issuecomment-1667030600
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was testing building a package on the staging branch . there is a PR for gradio that needs to go on staging. I was testing it was building properly. During the tests, i had to disable the test i mentioned in order to continue the build. Im not sure if its only my machine, but i thought someone might be interested.

ah ok, good to know.

since that test is passing on master, and thrift version hasn't changed, maybe it's a genuine failure. I'll try to build on staging to see If I can reproduce / bisect to find what changed
