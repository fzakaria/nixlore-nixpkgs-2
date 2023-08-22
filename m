From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.307.1 -> 2.308.0
Date: Tue, 22 Aug 2023 14:01:37 +0000
Message-ID: <249103.c1688249018@nixpkgs.nixlore.dev>
In-Reply-To: <249103@nixpkgs.nixlore.dev>
References: <249103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249103#issuecomment-1688249018
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to go with an option `nodeRuntimes` which accepts a list of Node.js runtime strings supported by upstream. That way, we can just update the list of accepted option values.
