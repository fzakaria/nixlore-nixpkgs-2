From: "catouc" <catouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-plugin-docs: init at v0.16.0
Date: Thu, 17 Aug 2023 14:53:17 +0000
Message-ID: <249387.c1682428678@nixpkgs.nixlore.dev>
In-Reply-To: <249387@nixpkgs.nixlore.dev>
References: <249387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249387#issuecomment-1682428678
X-GitHub-Login: catouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure, but maybe we should consider:
> 
> * adding them as runtime dependencies in the `propagatedBuildInputs` list
> * use `wrapProgram` to ensure these binaries are in the `PATH`

Yeah that sounds like a good idea! Should have tested it without my local env 🙃
Will play around with that and update, it's a little weird that it needs `go` in the path tbh but maybe they just call out to a process.
