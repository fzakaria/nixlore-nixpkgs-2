From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.2.6 -> 21.3.1
Date: Thu, 02 Dec 2021 17:20:03 +0000
Message-ID: <141793.c984834495@nixpkgs.nixlore.dev>
In-Reply-To: <141793@nixpkgs.nixlore.dev>
References: <141793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141793#issuecomment-984834495
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah drat, looks like VK_KHR_synchronization2 in RADV barely missed this release. Anyway haven't had any troubles running this on my desktop since it got released so :+1: 

(RADV Raytracing can cause driver resets, presumably due to being so slow unless used in a window for ants. Then again that feature is hidden behind `RADV_PERFTEST=rt` so anyone who runs into that was quite literally asking for it. Speaking of which, I've successfully used it on RDNA1 cards since there is a transparent compute shader fallback.)
