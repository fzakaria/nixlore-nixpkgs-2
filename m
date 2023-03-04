From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.6.2 -> 1.8.0
Date: Sat, 04 Mar 2023 07:16:54 +0000
Message-ID: <219450.c1454605430@nixpkgs.nixlore.dev>
In-Reply-To: <219450@nixpkgs.nixlore.dev>
References: <219450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219450#issuecomment-1454605430
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked that 5.1.2 won't throw.

see https://www.npmjs.com/package/analytics-node/v/5.2.0 

I don't think a network problem to a telemetry should crash the whole program.
As the deprecation message says, 5.2.0 is a breaking change (error handling) and should bump a major version.
It is not what ^5.1.2 actually wants.
