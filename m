From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Add an environment variable for specifying an NSS search path
Date: Fri, 18 Nov 2022 17:23:49 +0000
Message-ID: <111194.c1320314032@nixpkgs.nixlore.dev>
In-Reply-To: <111194@nixpkgs.nixlore.dev>
References: <111194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111194#issuecomment-1320314032
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a small note, I think a better name for such an env var is `NIX_IMPURE_RUNTIME_DIR` or something along those lines.

Thie explicitly only affects NSS module loading. I don't think that env var name is very helpful in conveying the message.
