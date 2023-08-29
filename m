From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobble: init at 1.3
Date: Tue, 29 Aug 2023 15:11:59 +0000
Message-ID: <251335.c1697639511@nixpkgs.nixlore.dev>
In-Reply-To: <251335@nixpkgs.nixlore.dev>
References: <251335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251335#issuecomment-1697639511
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg always evaluates all four platforms and skips ones the package isn't supported on at build time, as you can see by "skipped - no attempt" on the x86_64-darwin. aarch64-darwin capacity is just severely limited, but it's going to get skipped anyway.
