From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: hash ssh_known_hosts file
Date: Fri, 24 Jul 2020 11:27:34 +0000
Message-ID: <93542.c663494034@nixpkgs.nixlore.dev>
In-Reply-To: <93542@nixpkgs.nixlore.dev>
References: <93542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93542#issuecomment-663494034
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your comments. I agree with your points, especially the one about bruteforceability of hashed known_hosts. I didn't really think about it, but of course, host names usually have not enough entropy to be meaningfully secured by a hash function. Maybe this is really the wrong place to harden, as it would provide a false sense of security. I'll close this PR.
