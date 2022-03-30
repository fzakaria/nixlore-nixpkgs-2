From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Mass expanding of platforms from linux to unix
Date: Wed, 30 Mar 2022 20:32:59 +0000
Message-ID: <166371.c1083597346@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371#issuecomment-1083597346
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some of then are only useful on linux but many run on macOS without needing patches. I'm try to cut down on packages that "just build" but aren't useful.

I think mass changes to packages platforms is the wrong approach, you should only change the packages that you personally use / care about and that their upstream explicitly supports non-linux platforms. 

Mass changes will very likely _create_ work for _other maintainers_ as any incorrect changes here will generate PR/issues, etc and ultimately need to be reverted.
