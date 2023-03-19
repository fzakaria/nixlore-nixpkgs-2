From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: implement opt-in JIT support
Date: Sun, 19 Mar 2023 08:39:11 +0000
Message-ID: <221851.c1475153031@nixpkgs.nixlore.dev>
In-Reply-To: <221851@nixpkgs.nixlore.dev>
References: <221851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221851#issuecomment-1475153031
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, darwin is failing for the JIT variant, but appears to be working fine for the non-JIT version, so existing users won't be affected.

I guess the issue is fixable rather trivially, but I don't own a mac and I don't want to pay cloud-providers for that (this is something I implemented in my spare-time!), so I'm inclined to mark it as broken and wait for someone who's interested and has the resources to fix it unless somebody can give me a darwin environment.
