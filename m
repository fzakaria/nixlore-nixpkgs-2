From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Mon, 07 Aug 2023 12:47:25 +0000
Message-ID: <245394.c1667795004@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1667795004
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that your PR suffers from the same problem as upstream where the `dispatch.sr.ht` service has been deprecated, but its presence in the `services` list triggers a deprecation assertion that is fatal to the build:
> [..]
> Explicitly setting the `services` array is a viable workaround, but it is completely undocumented.

Thanks for trying it out and catching that! In my config, I have set it explicitly, since I don't use/need all services. I'll fix it and will set set up a test server with all services enabled for the future.

> On this note, what about updating the manual with a working example as well, since the one that is written there is no longer valid?

Good point, I will do that too. Should not be too much of a hassle, I think.
