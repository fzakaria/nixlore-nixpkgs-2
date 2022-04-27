From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: prevent writing non-writable configuration
Date: Wed, 27 Apr 2022 09:26:42 +0000
Message-ID: <146241.r954592503@nixpkgs.nixlore.dev>
In-Reply-To: <146241@nixpkgs.nixlore.dev>
References: <146241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146241#pullrequestreview-954592503
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems reasonable to me - even if it's writable it seems somewhat questionable whether it should be the responsibility of the preStart script to touch that file, but that has been there since the original introduction of the module...

Reviewed-by: raboof <raboof@users.noreply.github.com>
