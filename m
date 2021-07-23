From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong characters in `etc."xyz".source` causes system crash / unbootable system
Date: Fri, 23 Jul 2021 04:08:59 +0000
Message-ID: <130935.c885384996@nixpkgs.nixlore.dev>
In-Reply-To: <130935@nixpkgs.nixlore.dev>
References: <130935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130935#issuecomment-885384996
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this! Personally I'd prefer the second approach and it looks solid to me. I'd be happy to contribute a test case (which should be simple enough by just proving that the system is able to boot through the first activation properly).

The scalability issues shouldn't be much of an issue. If they do become an issue then I guess the most likely hotspot would be the escapeShellArgs usage.
