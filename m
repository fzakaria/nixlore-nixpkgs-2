From: "Tillerino" <Tillerino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maven: 3.8.6 -> 3.9.2
Date: Sat, 17 Jun 2023 13:35:25 +0000
Message-ID: <229144.c1595762630@nixpkgs.nixlore.dev>
In-Reply-To: <229144@nixpkgs.nixlore.dev>
References: <229144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229144#issuecomment-1595762630
X-GitHub-Login: Tillerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the Maven update itself, have you checked that the new hashes are deterministic? If so, let's update the hashes in a PR that will replace this automatic one.

Yes and yes. The 4th way problem needs to be solved first, though, because a Maven update immediately breaks the 4th way (see my essay above).

> Also, JUnit 4.12 is very outdated and should be marked as insecure (https://github.com/advisories/GHSA-269g-pwp5-87pp), it even seems right to remove it and its reverse dependencies completely from nixpkgs.

I'd be happy to rip out JUnit 4.12, the two Maven Hello example packages, and the 4th way build mechanism in a separate PR. I kind of want to know know the chances of that PR being accepted before I start the work, though.
