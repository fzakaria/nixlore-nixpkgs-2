From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 10:39:25 +0000
Message-ID: <201859.c1333560708@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1333560708
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think NixOS has been much more forgiving than other distributions: people had almost 10 years to move away from python2, we're 2 years past the EOL date (already extended two times), it's a security nightmare and burden to maintain for little benefits.

If removing python2 at this point doesn't seriously break unstable, I would just rip off the bandaid and stop thinking about it. The last few packages will deal with it or be removed as well.
