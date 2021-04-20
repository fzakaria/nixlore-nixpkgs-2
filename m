From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Generalize builder to any-bsd setup hook
Date: Tue, 20 Apr 2021 14:54:34 +0000
Message-ID: <119916.c823341015@nixpkgs.nixlore.dev>
In-Reply-To: <119916@nixpkgs.nixlore.dev>
References: <119916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119916#issuecomment-823341015
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the point of netBSDSetupHook?

I recall a few things did `NETBSDSRCDIR` and not just `BSDSRCDIR` (perhaps not intentionally). So I put that back.
