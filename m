From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Sun, 29 Jan 2023 12:33:37 +0000
Message-ID: <213320.c1407651668@nixpkgs.nixlore.dev>
In-Reply-To: <213320@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#issuecomment-1407651668
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm tests pass now, I have no idea what went wrong last year with this...

So back to my question in OP: what'd be a good way forward for this? Add with default=false and let users pick it? make a 'siskin' config option for all three as the XEP are siskin-specific?

also +Cc @pennae as he's done quite a few updates to the prosody modules recently
