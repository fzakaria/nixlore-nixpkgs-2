From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallel: please remove or fix
Date: Sat, 23 Jan 2021 16:14:07 +0000
Message-ID: <110584.c766111736@nixpkgs.nixlore.dev>
In-Reply-To: <110584@nixpkgs.nixlore.dev>
References: <110584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110584#issuecomment-766111736
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If users are still annoyed they need to silence it, they could use something else or patch it themselves.

Since this is nix, we are technically able to provide a flag `disableNagMessage` that does it and people can set it with `parallel.override { disableNagMessage = true; }`.

I think that would be a good compromise. Please feel free to submit a PR with the patch and the flag @rkoe (or anybody else of course).
