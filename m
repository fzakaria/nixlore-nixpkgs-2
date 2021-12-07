From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.makeOverridable: Inject nonOverriddenArgs
Date: Tue, 07 Dec 2021 19:32:07 +0000
Message-ID: <148355.c988208743@nixpkgs.nixlore.dev>
In-Reply-To: <148355@nixpkgs.nixlore.dev>
References: <148355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148355#issuecomment-988208743
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Yes, it uses `lib.functionArgs` and is simply a shortcut for the second expression you sent. Does it make sense to have a shortcut like this, or is it best left to the user (or nixos-search evaluator) to do manually?
