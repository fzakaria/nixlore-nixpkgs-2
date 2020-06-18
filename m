From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: Use OpenSSL 1.0.2 (incompatible with OpenSSL 1.1)
Date: Thu, 18 Jun 2020 14:11:18 +0000
Message-ID: <89533.c646044845@nixpkgs.nixlore.dev>
In-Reply-To: <89533@nixpkgs.nixlore.dev>
References: <89533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89533#issuecomment-646044845
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a fair point.  I'm having some difficulty getting the newest version compiled and working because it's attempting to use the network to download quicklisp and packages, and I've never had to build a package using quicklisp, and if I'm going to file a bug, I'd like to ensure that it's still a problem in HEAD.

Any ideas?
