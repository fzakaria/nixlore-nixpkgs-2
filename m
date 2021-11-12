From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Fri, 12 Nov 2021 00:18:08 +0000
Message-ID: <131891.r804317201@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#pullrequestreview-804317201
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm fine with merging as-is, but we should refrain from manually adding the changes added to element-desktop to many derivations and use it as a building block for additional improvements that will trickle its way down to packages in a more DRY fashion as suggested by @uri-canva.

Reviewed-by: starcraft66 <starcraft66@users.noreply.github.com>
