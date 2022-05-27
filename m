From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Fri, 27 May 2022 16:50:07 +0000
Message-ID: <174578.c1139793387@nixpkgs.nixlore.dev>
In-Reply-To: <174578@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#issuecomment-1139793387
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I always appreciated your detailed feedback and experience on prs.

However, I think that the discussion around *update script written in nix with tests* vs. *update script written in bash* is not going into a fruitful direction.

Feedback like that:
> Then your update script is not great. Usually the version is updated and then the hash in the same run.

is not constructive and leads nowhere (especially when the update script is currently working as intended).

I propose to move forward with the current working update script written in nix. Time will tell if it is indeed as fragile as you write it to be. If it is then the burden is on me since I am the maintainer and I'll gladly fix it and convert it to a bash script using pup.
