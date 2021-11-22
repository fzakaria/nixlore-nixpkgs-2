From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.3.3 -> 1.3.6
Date: Mon, 22 Nov 2021 14:22:30 +0000
Message-ID: <146628.c975578516@nixpkgs.nixlore.dev>
In-Reply-To: <146628@nixpkgs.nixlore.dev>
References: <146628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146628#issuecomment-975578516
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the appropriate level to fix the multiple deps versions?

Upstream. The dependencies get pulled in because `dotnet restore` fetches them, there's not much we can do about that. Some code might be dependant on these specific versions.

We could remove completely duplicated dependencies from different lockfiles, though that's a bit out of scope for this PR.
