From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Sun, 12 Nov 2023 14:28:47 +0000
Message-ID: <251995.c1807144516@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1807144516
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jceb fakechroot is an option if you can get it to not cause buffer overflows like it was doing before: https://github.com/NixOS/nixpkgs/pull/248735/commits/ca072c08a2543b4a7a107ebbfbb03ab23426f6ed

See https://github.com/NixOS/nixpkgs/pull/248735#issuecomment-1680718547
