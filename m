From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] globalprotect-openconnect: 1.4.8 -> 1.4.9
Date: Sun, 29 Jan 2023 14:54:59 +0000
Message-ID: <212587.c1407684994@nixpkgs.nixlore.dev>
In-Reply-To: <212587@nixpkgs.nixlore.dev>
References: <212587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212587#issuecomment-1407684994
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update _looks_ fine to me, but I was hoping to confirm that I could still connect to my company's VPN before approving the PR.

So, I've been trying to rebuild this along with #212806.  But, the `webkitgtk` rebuilds that result keep getting killed by the `oom-killer`.  :(

Though I see that other PR merged to master overnight, so maybe those builds will be cached now; I'll try again.
