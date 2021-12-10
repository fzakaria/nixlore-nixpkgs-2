From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Add a massive test and do a slight refactor
Date: Fri, 10 Dec 2021 11:49:39 +0000
Message-ID: <149837.c990905824@nixpkgs.nixlore.dev>
In-Reply-To: <149837@nixpkgs.nixlore.dev>
References: <149837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149837#issuecomment-990905824
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos I didn't wait for your review because I was sprinting the changesets and I plan on continuing that. After this PR there is another in the pipeline that will touch up on the "restart by activation script" logic (and maybe yet another small one?) and then I will get to the final PR that restarts sockets. This will be the one I won't push people about merging and instead give you (and others) some time to test and review it. I am a lot more comfortable now because I was able to find the mentioned issues in the code and I talked my new approach through with some committers. The next revision of this functionality will have less edge cases and have a test suite that is able to catch the behaviour that was previously broken.
