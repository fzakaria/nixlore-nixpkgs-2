From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: 0.5 -> 0.6
Date: Mon, 15 Jun 2020 10:41:06 +0000
Message-ID: <90442.c644050732@nixpkgs.nixlore.dev>
In-Reply-To: <90442@nixpkgs.nixlore.dev>
References: <90442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90442#issuecomment-644050732
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that the new build works, and I also took a cursory ten-minute glance at the diff to verify that no egregrious backdoor managed to sneak its way in.

The new argument to `memmove` in `array.c:122` fixes an off-by-one error. I don't know whether the error was security-relevant.
