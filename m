From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbcl: cleanup old versions
Date: Tue, 11 Apr 2023 18:52:18 +0000
Message-ID: <209024.c1503924623@nixpkgs.nixlore.dev>
In-Reply-To: <209024@nixpkgs.nixlore.dev>
References: <209024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209024#issuecomment-1503924623
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be fine with removing CLPM from nixpkgs. It has not been actively developed past year and I doubt anyone is using it. Also, as you may have noticed, it usually breaks when updating SBCL. 

Just a suggestion, not sure what's the policy regarding removing a package from nixpkgs.
