From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.27 -> 8.0.28
Date: Thu, 18 Mar 2021 06:52:01 +0000
Message-ID: <116675.c801678106@nixpkgs.nixlore.dev>
In-Reply-To: <116675@nixpkgs.nixlore.dev>
References: <116675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116675#issuecomment-801678106
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ![image](https://user-images.githubusercontent.com/641278/111549606-d6751f00-8752-11eb-8b5d-dd61aa501d80.png)
> 
> I downloaded the binary fro r-ryantm's cachix and launched it. When you hit the 'Visit 1Password.com to Sign In' link, it doesn't do anything and I see a segfault in the stderr.

Odd, I re-authenticated and it works fine here. However, the segfault in your case seems to be in `gio` (or `xdg-open`), not 1Password itself.
