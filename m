From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix indentation
Date: Wed, 17 Nov 2021 21:54:43 +0000
Message-ID: <145841.c972108348@nixpkgs.nixlore.dev>
In-Reply-To: <145841@nixpkgs.nixlore.dev>
References: <145841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145841#issuecomment-972108348
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ci fails. `vanity.sh` is not completely fixed.

I originally left it like that because the "indentation" is inside strings. I've added a separate commit changing that, but it's more risky. We shouldn't really use literal tabs inside Bash scripts in any case; it's really easy to mess up without noticing.
