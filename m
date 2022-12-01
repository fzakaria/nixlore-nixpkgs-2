From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.spsdk: fix build by relaxing versions
Date: Thu, 01 Dec 2022 21:16:51 +0000
Message-ID: <203343.c1334455829@nixpkgs.nixlore.dev>
In-Reply-To: <203343@nixpkgs.nixlore.dev>
References: <203343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203343#issuecomment-1334455829
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check failures look related to the fact that this package depends on unfree packages.
