From: "pradyuman" <pradyuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyper: 2.1.2 -> 3.1.0-canary.4
Date: Wed, 24 Jun 2020 21:44:50 +0000
Message-ID: <91153.c649089651@nixpkgs.nixlore.dev>
In-Reply-To: <91153@nixpkgs.nixlore.dev>
References: <91153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91153#issuecomment-649089651
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timstott Ah, that's unfortunate. It looks like the node-pty error is a known issue: vercel/hyper#3321. The native-reg error is apparently harmless: vercel/hyper#4320

I'm unable to reproduce this issue on my machine but I'll do some research to see if there's any additional information I can find. In the meantime, I'll link this PR in the GitHub issue and see if the hyper team has an idea of how to debug this.

Thanks for your help!
