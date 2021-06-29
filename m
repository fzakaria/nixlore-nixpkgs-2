From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: make tests pass by fixing a conntrack-tools dep and a missing dir
Date: Tue, 29 Jun 2021 08:15:11 +0000
Message-ID: <128546.c870381517@nixpkgs.nixlore.dev>
In-Reply-To: <128546@nixpkgs.nixlore.dev>
References: <128546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128546#issuecomment-870381517
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're still at 1.20.X on our prod cluster, so I haven't seen (or heard of) that runc bug (yet). Adding the required workarounds in the case seems safe enough for me. Thanks for that! We should remember to track the progress of related fixes upstream.

As for the rest of the fixes: :+1:
