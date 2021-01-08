From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-cluster: Remove go1.14 pinning.
Date: Fri, 08 Jan 2021 23:58:42 +0000
Message-ID: <107941.c757054082@nixpkgs.nixlore.dev>
In-Reply-To: <107941@nixpkgs.nixlore.dev>
References: <107941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107941#issuecomment-757054082
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't enable those checks either. They're disabled for a reason - they spend 10 minutes doing nothing and then fail due to no network. If you're going to do anything, add an installcheck as I suggested
