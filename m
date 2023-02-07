From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Tue, 07 Feb 2023 23:04:07 +0000
Message-ID: <214869.c1421590753@nixpkgs.nixlore.dev>
In-Reply-To: <214869@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#issuecomment-1421590753
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What doesn't?

Simple fetchers don't. Well, they do need maintenance, but not in a way that causes the output hash to change, hence breaking.



> And aren't source builds generally preferred anymore?

Until we have RFC92 to remove the need for complex fetchers, I think we have a trade-off. I'd rather acknowledge the trade-off than pick sides.
