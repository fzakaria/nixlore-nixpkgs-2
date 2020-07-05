From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: 3.52.1 -> 3.54
Date: Sun, 05 Jul 2020 21:23:51 +0000
Message-ID: <91746.c653940987@nixpkgs.nixlore.dev>
In-Reply-To: <91746@nixpkgs.nixlore.dev>
References: <91746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91746#issuecomment-653940987
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There another instance of patching .mk files, in `postPatch`. That's darwin specific though and I don't have any :apple: hardware.

Also: we might not want merge this as is, because it will break at least firefox-est-68, see #92043
