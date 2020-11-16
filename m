From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: fix builds on non-x86_64-linux platforms
Date: Mon, 16 Nov 2020 20:47:18 +0000
Message-ID: <103973.r531757998@nixpkgs.nixlore.dev>
In-Reply-To: <103973@nixpkgs.nixlore.dev>
References: <103973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103973#pullrequestreview-531757998
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks good, but the ofborg is still building, and might not finish because it seems to be building the world on aarch64:

https://logs.nix.ci/?attempt_id=f70c6e0c-25ad-4986-b237-685aa8e6ac5f&key=nixos%2Fnixpkgs.103973

@kisik21 What do I need to tell the Marvin if I do have merge permissions and would merge, but first want to give the ofborg the chance to finish the build (e.g. "merge if CI goes green")?

Reviewed-by: nh2 <nh2@users.noreply.github.com>
