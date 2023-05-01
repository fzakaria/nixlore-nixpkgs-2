From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2206 -> 2303
Date: Mon, 01 May 2023 13:43:57 +0000
Message-ID: <229242.c1529722552@nixpkgs.nixlore.dev>
In-Reply-To: <229242@nixpkgs.nixlore.dev>
References: <229242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229242#issuecomment-1529722552
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason this update was held back for so long is because the non-legacy binary was prone to crashing. I tested this literally 12 days ago when I did my last PR for this for a bugfix and it was still the case. I'm not sure what changed since then... but it doesnt seem to be crashing anymore.  nice :D

reference on the crash issue: https://github.com/NixOS/nixpkgs/pull/167563
