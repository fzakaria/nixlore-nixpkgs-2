From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vips: 8.13.3 -> 8.14.1
Date: Tue, 07 Feb 2023 13:26:22 +0000
Message-ID: <215074.c1420774165@nixpkgs.nixlore.dev>
In-Reply-To: <215074@nixpkgs.nixlore.dev>
References: <215074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215074#issuecomment-1420774165
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am assuming tests are not passing on darwin without `__darwinAllowLocalNetworking = true;`? assuming it is required, I do not oppose it, but I have not tested it with and without myself.
> 
> also, are we sure that the imaginary change should not be a separate pr?

No. It is a separate commit, that is fine.
But ideally it should be one commit per package for an upgrade with details being part of commit message.
