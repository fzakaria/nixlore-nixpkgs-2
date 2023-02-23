From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: separateDebugInfo = true
Date: Thu, 23 Feb 2023 21:21:32 +0000
Message-ID: <216864.c1442448578@nixpkgs.nixlore.dev>
In-Reply-To: <216864@nixpkgs.nixlore.dev>
References: <216864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216864#issuecomment-1442448578
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Yes. It would be something like `root-debug` aside from 'root'.

BTW, I just observed that `separateDebugInfo` behaves differently on Darwin -- it doesn't even produce the `.debug` output like it does on Linux! Not sure how to make a wrapper under such condition.
