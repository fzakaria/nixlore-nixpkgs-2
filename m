From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest.quorum: Patch test to not run indefinitely
Date: Thu, 20 Jan 2022 18:47:30 +0000
Message-ID: <155904.c1017812710@nixpkgs.nixlore.dev>
In-Reply-To: <155904@nixpkgs.nixlore.dev>
References: <155904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155904#issuecomment-1017812710
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of these should be `succeed` rather than `wait_until_succeeds`. Also yikes @ line 67...
