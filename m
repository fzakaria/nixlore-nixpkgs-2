From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-dock: unstable-2022-09-06 -> unstable-2023-03-31
Date: Tue, 31 Jan 2023 22:07:37 +0000
Message-ID: <213619.r1278095301@nixpkgs.nixlore.dev>
In-Reply-To: <213619@nixpkgs.nixlore.dev>
References: <213619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213619#pullrequestreview-1278095301
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Actually, please wait a bit.

I'm more confused about this version. Version _of what_ do we need here? Of the environment this is running in? If so, then this is the wrong thing to do: that environment might be completely different from the version that we could depend on now (think system vs user profiles in NixOS or non-NixOS distributions).
