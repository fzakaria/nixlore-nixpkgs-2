From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt515: Update KDE Qt 5.15 patches
Date: Thu, 10 Feb 2022 20:35:59 +0000
Message-ID: <156376.c1035482065@nixpkgs.nixlore.dev>
In-Reply-To: <156376@nixpkgs.nixlore.dev>
References: <156376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156376#issuecomment-1035482065
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not reviewed the changes, but I can say that they work! I've tested this on my Ryzen laptop, and my Nvidia-powered Desktop machine. Without these patches, Plasma would only start... less than 10% of the time with my 4K TV and ultrawide-1440p monitor attached. With these patches, Plasma boots up nice and smoothly. (Still some artifacting going on that I think is just nvidia/gbm stuffs.)
