From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Thu, 05 Nov 2020 23:13:03 +0000
Message-ID: <102946.c722698659@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-722698659
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As the `go_bootstrap` timezone tests already require disabling/patching, I'd rather don't revert that commit so we don't need to bother with them in the future.

It was valuable because it helped change my mind, letting me find the root cause and a better solution. That doesn't necessarily mean it will be valuable in the future though.
I'm leaning towards keeping the test, but I don't feel strongly about it.
