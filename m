From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: generalise showPlatforms
Date: Fri, 24 Mar 2023 07:23:56 +0000
Message-ID: <222792.c1482366627@nixpkgs.nixlore.dev>
In-Reply-To: <222792@nixpkgs.nixlore.dev>
References: <222792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222792#issuecomment-1482366627
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not the one introducing the output of the platforms in the error message. The pull requests I made are to fix obvious problems, like breaking nixpkgs-review. There are certainly edge cases that I didn't detect, and I clearly mentioned one of them in the first PR.

@amjoseph-nixpkgs Maybe you'll want to fix this for static and cross builds, but if not, I'd suggest completely revert the commits beginning from @SuperSandro2000's.
