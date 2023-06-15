From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Thu, 15 Jun 2023 12:50:29 +0000
Message-ID: <236278.c1592984475@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1592984475
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ch1keen: Can you describe your testing method to me? I want to replicate it locally and test the replacement and so I want to test it similarly. If you've got an inputs that you can pass along, I would be appreciative. 

I will note that usage of `makeBinPath` is wholly unnecessary here. That invocation is - to the best of my knowledge - exactly equivalent to `${pkgs.yasm}/bin/yasm`.
