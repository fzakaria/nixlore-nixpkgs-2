From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 13 Apr 2022 15:42:43 +0000
Message-ID: <153072.c1098206905@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1098206905
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented what I think is compatibility with RFC 42, there might be some things that can be done better/easier but it seems to be working at least :)

For now I let the property names be as they should be in the config file, for example `settings.EnableDebug` which is not really the correct style. I could not find how to easily do this properly, which I think is only capitalizing the first character (`settings.enableDebug = true` -> `EnableDebug 1`).
