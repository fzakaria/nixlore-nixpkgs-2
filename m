From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mill: removing MILL_VERSION variable
Date: Fri, 13 Nov 2020 20:40:22 +0000
Message-ID: <103736.c727019560@nixpkgs.nixlore.dev>
In-Reply-To: <103736@nixpkgs.nixlore.dev>
References: <103736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103736#issuecomment-727019560
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the feedback, I didn't know about that setting :-)

There is a variable setting the default version, here in the mill launcher script:

https://github.com/lihaoyi/mill/blob/master/mill#L6

Isn't it cleaner to let the tool handle this, and let the user override it if necessary? I have no strong opinions about this though. Is there any advantage to let nix handle this? Will it be more reproducible / reliable?

The reason I removed it, was because a user wanted to be able to handle this himself. I agree with that, and adding this was probably a mistake on my part.
