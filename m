From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add github action to wait for ofborg
Date: Wed, 05 Aug 2020 05:35:21 +0000
Message-ID: <93581.c668990078@nixpkgs.nixlore.dev>
In-Reply-To: <93581@nixpkgs.nixlore.dev>
References: <93581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93581#issuecomment-668990078
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Builds started by an manual `ofborg build ***` satisfy this check, can we limit it to successful evals?
> 
> ![1](https://user-images.githubusercontent.com/59103226/89372066-716f3a80-d728-11ea-962b-20fc7cc50124.png)

It could check for a specific eval, but to be honest before we do this we rather should consider making the eval job a required check...
