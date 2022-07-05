From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Tue, 05 Jul 2022 07:03:42 +0000
Message-ID: <173949.c1174694053@nixpkgs.nixlore.dev>
In-Reply-To: <173949@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#issuecomment-1174694053
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've come back to this PR a few times and I'm not sure how to reduce the complexity of this code any more than it already has. Realistically outside of added test-cases, this PR only introduces 3-4 lines of code ignoring whitespace and code broken up over multiple lines to improve readability (the if else).
