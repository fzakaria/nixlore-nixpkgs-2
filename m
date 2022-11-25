From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 25 Nov 2022 22:57:57 +0000
Message-ID: <201859.c1327921920@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1327921920
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I don't see that as acceptable for obvious reasons. resholve is a build-time dependency for these packages, not a runtime one. 

I don't have a dog in the fight of whether python27 is marked insecure or even included at all in all-packages, but resholve does require it one way or another.
