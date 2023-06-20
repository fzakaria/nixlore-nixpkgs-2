From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.pushDownProperties` visibility change breaks external users
Date: Tue, 20 Jun 2023 00:19:23 +0000
Message-ID: <231427.c1597903310@nixpkgs.nixlore.dev>
In-Reply-To: <231427@nixpkgs.nixlore.dev>
References: <231427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231427#issuecomment-1597903310
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have another issue with a highly similar use case now (#238592), which can be covered by a perhaps more user friendly function such as `mkDynamicMerge` above.

Also I've recently had to use it for a different use case as well
 - `mergeAttrDefinitionsWithPrio` in https://github.com/NixOS/nixpkgs/pull/238136

So although we can cover a manageable set of just 2 use cases for now, I don't feel confident that those two functions cover everything, so I'm open to undeprecating the `pushDownProperties` function as well.
