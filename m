From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylish: fix missing dependencies
Date: Sun, 29 Jan 2023 23:06:15 +0000
Message-ID: <209728.c1407796096@nixpkgs.nixlore.dev>
In-Reply-To: <209728@nixpkgs.nixlore.dev>
References: <209728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209728#issuecomment-1407796096
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @t-chab

I was curious if resholve would be able to handle styli.sh so I gave it a try today. 

It didn't take me long to decide there were too many linux dependencies (and probably some that should be optional?) to feel confident enough to PR something, but I decided to push the result up in case the list of packages it identified is helpful.

https://github.com/abathur/nixpkgs/commit/356d4735ea8731b2efc08c54705e62e51c6137f2
