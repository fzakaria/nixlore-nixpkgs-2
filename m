From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabula: pin jre version
Date: Sat, 25 Mar 2023 19:19:20 +0000
Message-ID: <222581.c1483901755@nixpkgs.nixlore.dev>
In-Reply-To: <222581@nixpkgs.nixlore.dev>
References: <222581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222581#issuecomment-1483901755
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am still getting an error in the Web UI:
> 
> > (SystemCallError) Unknown error (SystemCallError) - Unknown Error (0) - ./enumerator.jar

Did this work for you _before_ this PR?
What platform are you on, also?

It's possibly that there is more than one runtime problem on some platforms, and this change only fixes one of them.
