From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [bypass staging-next] Merge pull request #157631 from ivanbrennan/re-add-alsa-lib-patch
Date: Thu, 10 Feb 2022 12:15:58 +0000
Message-ID: <158949.c1034853604@nixpkgs.nixlore.dev>
In-Reply-To: <158949@nixpkgs.nixlore.dev>
References: <158949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158949#issuecomment-1034853604
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm just worried that things are gonna stay broken while staging-next is figured out.

There are security fixes in `staging-next` that I'd prioritize over partially broken audio.

> We might as well merge `staging-next` as that's not much higher anymore.

Can we throttle darwin builds on `staging-next-21.11` to speed up `staging-next` a bit?
