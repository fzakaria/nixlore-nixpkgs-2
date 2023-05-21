From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] release: cache all insecure packages except the worse ones
Date: Sun, 21 May 2023 16:46:29 +0000
Message-ID: <233028.c1556222820@nixpkgs.nixlore.dev>
In-Reply-To: <233028@nixpkgs.nixlore.dev>
References: <233028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233028#issuecomment-1556222820
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This way of blacklisting doesn't work transitively, i.e. they can still get pulled by another package to get built on Hydra. Maybe it doesn't really work now already.

What about blocking the offenders directly from the `allowedInsecurePredicate`?
