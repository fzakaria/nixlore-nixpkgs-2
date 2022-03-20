From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebp: fix source revision tag
Date: Sun, 20 Mar 2022 17:29:46 +0000
Message-ID: <164995.c1073297020@nixpkgs.nixlore.dev>
In-Reply-To: <164995@nixpkgs.nixlore.dev>
References: <164995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164995#issuecomment-1073297020
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah good catch. I've updated this to use `"v"+version` instead, which is the same as the old hash.
