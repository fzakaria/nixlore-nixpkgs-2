From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: fix build
Date: Wed, 30 Mar 2022 01:38:40 +0000
Message-ID: <166320.c1082528220@nixpkgs.nixlore.dev>
In-Reply-To: <166320@nixpkgs.nixlore.dev>
References: <166320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166320#issuecomment-1082528220
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fixes it for me.
> 
> Result of `nixpkgs-review pr 166320` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package built:

Yes it fixes it for this version of CLion but after the update, the fix will have to be reverted or changed
Even tho there is no difference in the tar files that is really weird.
(false I was just testing it wrongly)

Do you have any idea why could be causing that issue?
