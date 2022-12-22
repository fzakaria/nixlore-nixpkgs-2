From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: Increase number of retries in testing
Date: Thu, 22 Dec 2022 00:34:25 +0000
Message-ID: <205983.c1362255089@nixpkgs.nixlore.dev>
In-Reply-To: <205983@nixpkgs.nixlore.dev>
References: <205983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205983#issuecomment-1362255089
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it's good to go. I'm cautious of the new retry logic as miraculously it wasn't even required for that invocation I tried earlier today. I'd like to see it do at least one retry not on my local machine. I'll keep an eye on a few nixpkgs builds after it's merged anyway.
