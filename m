From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Tue, 12 Sep 2023 08:20:42 +0000
Message-ID: <243242.c1715234250@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1715234250
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this PR up to use 254.3 and fixed the conflicts here: https://github.com/nikstur/nixpkgs/tree/systemd-254

As far as I understand the comments in this history, we should be good to go.

@RaitoBezarius please let me know how you want me to incorporate these changes into your branch.

We have these action items on our todo list:

- Improve the hibernation/resume situation
- Improve the permission situation on `/boot`
