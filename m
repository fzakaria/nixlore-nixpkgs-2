From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 5.14 -> 5.15
Date: Fri, 03 Dec 2021 16:52:31 +0000
Message-ID: <148271.c985673625@nixpkgs.nixlore.dev>
In-Reply-To: <148271@nixpkgs.nixlore.dev>
References: <148271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148271#issuecomment-985673625
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm convinced by the linux 5.15 argument :heavy_check_mark: 

I think though we are going to have to introduce some sort of policy that backports _at least_ get `nixpkgs-review`ed on all hydra-built platforms before merge, because I'm sure we introduced stable-branch breakages during 21.05.
