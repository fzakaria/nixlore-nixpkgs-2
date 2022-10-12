From: "kouyk" <kouyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains.gateway: init at 223.6160.27
Date: Wed, 12 Oct 2022 18:09:40 +0000
Message-ID: <195132.c1276553798@nixpkgs.nixlore.dev>
In-Reply-To: <195132@nixpkgs.nixlore.dev>
References: <195132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195132#issuecomment-1276553798
X-GitHub-Login: kouyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The IDE does throw a lot of exceptions though ([example](https://gist.github.com/raphaelr/81cb36e561d01825f88ad93601415edf), shows up as a red notification in the bottom right), I don't know if this is our fault for using a bad JDK or an upstream problem.

I've mainly been using CLion, while I didn't notice the same issues there are some other problems such as the IDE can't be restarted remotely, plugins don't behave the same way as when running natively etc. The logs don't seem helpful enough to diagnose this issue. I don't have another non nixos system to verify these issues, but I think Gateway is at least usable for now, more importantly other IDEs can also launch a remote instance once the appropriate env var is set.
