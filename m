From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Thu, 03 Dec 2020 14:02:09 +0000
Message-ID: <105439.c738012853@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-738012853
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar enough with our usage of `broken` in general to know if this is a valid use case for it, so I will defer to you.

I bisected the failure, it's https://github.com/NixOS/nixpkgs/commit/473b341fb1aa01c23eb0ed942a03463cf029e21b, not the big sur change.
