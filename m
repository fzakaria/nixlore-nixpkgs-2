From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: make work on darwin
Date: Fri, 28 Jan 2022 13:19:41 +0000
Message-ID: <157134.c1024218997@nixpkgs.nixlore.dev>
In-Reply-To: <157134@nixpkgs.nixlore.dev>
References: <157134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157134#issuecomment-1024218997
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold up.  I'm very confused.

So the package is broken and doesn't work on darwin, so we are removing the wrapper -- which AFAICT is unrelated to the breakage, but breaks it further.  **But we neither mark the package as broken nor remove darwin from its supported platforms?**

And this solution contains a patch literally labelled "temporary", with a reference to the already-merged upstream fix, and instructions for when the already-merged upstream fix is released, but you are closing it because we won't carry permanent patches?

I can understand many reasons for not wanting to merge this, but your stated reasons don't make sense.  Did you read the code?
