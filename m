From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hub: Add test, git reference
Date: Sat, 02 Jan 2021 23:30:58 +0000
Message-ID: <107887.c753543429@nixpkgs.nixlore.dev>
In-Reply-To: <107887@nixpkgs.nixlore.dev>
References: <107887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107887#issuecomment-753543429
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus Is there a reason you're not using `installCheckPhase` ([example](https://github.com/NixOS/nixpkgs/commit/51031a8d73007115dd5ba9b71449483704699685)) for tests like this? Booting two VMs for a basic test seems kind of heavy and it doesn't cover darwin either.
