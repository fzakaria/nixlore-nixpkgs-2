From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support journal gatewayd
Date: Sat, 31 Oct 2020 16:15:37 +0000
Message-ID: <102213.c719954831@nixpkgs.nixlore.dev>
In-Reply-To: <102213@nixpkgs.nixlore.dev>
References: <102213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102213#issuecomment-719954831
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Thanks for the link. 
I started to discuss about this feature in the PR #101885 . 
I would however prefer to let this PR open because it's not improvement but a bug fix (the NixOS option `services.journald.enableHttpGateway` is currently broken).
