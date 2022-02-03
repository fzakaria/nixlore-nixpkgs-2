From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Consume self-deploy's startAt attribute
Date: Thu, 03 Feb 2022 06:08:15 +0000
Message-ID: <157883.c1028633277@nixpkgs.nixlore.dev>
In-Reply-To: <157883@nixpkgs.nixlore.dev>
References: <157883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157883#issuecomment-1028633277
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch! Must have missed it when I rewrote the service for nixpkgs. I admit I'm happy to see actual use of the self-deploy service in the wild -- I've meant to write a blog post about it for ages but have never gotten around to it.

All looks good to me.

My personal preferences would prefer `inherit (cfg) startAt;` as I feel it makes it ever so slightly more transparent that the option is a direct passthrough to `systemd.services.<name>` for readers of the code but I'll be the first to admit that's just my own personal convention and I wouldn't be torn up if you prefer yours.
