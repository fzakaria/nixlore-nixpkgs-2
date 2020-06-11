From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Thu, 11 Jun 2020 17:37:18 +0000
Message-ID: <90058.c642829720@nixpkgs.nixlore.dev>
In-Reply-To: <90058@nixpkgs.nixlore.dev>
References: <90058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90058#issuecomment-642829720
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes ok I will look at it tomorrow morning. I am thinking of actually reverting the change to 3.8. There are so many applications also depending on `aiohttp` that it would mean many people will end up with both 3.7 and 3.8 on their system. cc @jonringer

We could revert the 3.8 bump in staging and push that change to the `python-unstable` branch if it makes stabilizing staging-next easier. 

I can go through and pin all the applications that use aiohttp to python37. But in general I don't think we should put off the python38 bump much longer, it's been available for many months now.
