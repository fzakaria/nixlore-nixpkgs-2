From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Tue, 07 Jun 2022 21:35:42 +0000
Message-ID: <176152.c1149192475@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1149192475
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like there was a reason for the if, elif chaining, but maybe it's just how it was written.
> 
> Could that be because we're using a very old bash on MacOS and this is used during bootstrap or something? Hopefully someone else can confirm or deny.
> 
> @happysalada do you know?

I thought it might have been due to sh vs bash, but I verified that dash supports case and so I'd suspect old bash would too.
