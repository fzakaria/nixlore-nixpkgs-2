From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow Firefox telemetry
Date: Tue, 25 May 2021 23:16:02 +0000
Message-ID: <121826.c848331887@nixpkgs.nixlore.dev>
In-Reply-To: <121826@nixpkgs.nixlore.dev>
References: <121826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121826#issuecomment-848331887
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so since the from-source nature of nixpkgs can extend all the way into the browser extensions, it seems like MOZ_REQUIRE_SIGNING is incompatible with that, unless I'm missing something. All the builds run in a sandbox and cannot reach the internet to get signed or anything.
