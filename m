From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whois: fix build with Clang
Date: Fri, 13 Oct 2023 12:34:57 +0000
Message-ID: <260791.r1676386324@nixpkgs.nixlore.dev>
In-Reply-To: <260791@nixpkgs.nixlore.dev>
References: <260791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260791#pullrequestreview-1676386324
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! Successfully tested build and basic functionality on x86_64-darwin.

But why is it that clang is also `__GNUC__`? Is it some sort of awful compatibility thing like how everything is `User-Agent: Mozilla`?

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
