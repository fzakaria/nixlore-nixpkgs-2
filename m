From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: Assert that users keys are all one-line
Date: Tue, 18 Jan 2022 21:10:42 +0000
Message-ID: <155427.c1015836810@nixpkgs.nixlore.dev>
In-Reply-To: <155427@nixpkgs.nixlore.dev>
References: <155427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155427#issuecomment-1015836810
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @pennae suggested, I re-implemented this using an option type instead of an assert: https://github.com/NixOS/nixpkgs/pull/155427

We could merge both for extra safety but I think that's not necessary.
