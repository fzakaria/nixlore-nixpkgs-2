From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.h5py: 3.1.0 -> 3.2.1
Date: Fri, 09 Apr 2021 00:14:51 +0000
Message-ID: <118844.c816314958@nixpkgs.nixlore.dev>
In-Reply-To: <118844@nixpkgs.nixlore.dev>
References: <118844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118844#issuecomment-816314958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `hickle` want [`h5py<3.0.0`](https://github.com/telegraphic/hickle/blob/master/requirements.txt?rgh-link-date=2021-04-08T21%3A42%3A57Z).
>
> ```shell
>   ERROR: Could not find a version that satisfies the requirement h5py<3.0.0,>=2.8.0 (from hickle)
> ```
That was already broken before this update. Let me run nixpkgs-review and then we can decide what to do with the failures.
