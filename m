From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: fix missing icons (librsvg)
Date: Fri, 09 Oct 2020 11:12:55 +0000
Message-ID: <98116.c706120735@nixpkgs.nixlore.dev>
In-Reply-To: <98116@nixpkgs.nixlore.dev>
References: <98116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98116#issuecomment-706120735
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I switched to 20.09: I noticed the problem but this commit is not fixing it. Also, It's more serious than just aesthetics: various menus are not working because the code loading the icons is throwing exceptions.

I think the application is not wrapped correctly. 
@timjrd Is it working for you, now? If it is, it means the program is picking up whatever resources or library it needs from your environment as an impurity.
