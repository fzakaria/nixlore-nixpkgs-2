From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Fri, 31 Mar 2023 20:06:51 +0000
Message-ID: <213619.c1492549581@nixpkgs.nixlore.dev>
In-Reply-To: <213619@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#issuecomment-1492549581
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/212828 has been properly fixed upstream in https://invent.kde.org/plasma/latte-dock/-/commit/4f93251d8c635c6150483ecb321eb276f34d4280

So this PR is now just an update to the latest git commit with the added build dependency 'plasma-workspace'.

I would backport this to 22.11, but I'll leave that up to you.
