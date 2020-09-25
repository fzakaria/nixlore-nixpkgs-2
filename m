From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Fri, 25 Sep 2020 11:20:20 +0000
Message-ID: <95369.c698874143@nixpkgs.nixlore.dev>
In-Reply-To: <95369@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#issuecomment-698874143
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, well. That is a finicky thing. I guess somewhere something introduced a runtime dependency on the Haskell ecosystem.

I honestly don‘t know what the best practices are to prevent such a thing.

If we know what the issue is we can probably fix something with references-to or simpler, but somebody will have to compare those two closures and it's dependency trees to find out where the issue lies.
