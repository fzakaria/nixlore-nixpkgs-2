From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.05] awscli2: 2.7.9 -> 2.7.14
Date: Wed, 20 Jul 2022 02:43:15 +0000
Message-ID: <182161.c1189744114@nixpkgs.nixlore.dev>
In-Reply-To: <182161@nixpkgs.nixlore.dev>
References: <182161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182161#issuecomment-1189744114
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Gonna have to manually cherrypick d4f419a1103d0e7ac31b19c8a9dd58f9bf9456f9 onto this branch -- will do so tomorrow.~~

Actually, better idea: I'll backport #176447, which means we even get a new package there (in addition to fixing this backport). Win-win!
