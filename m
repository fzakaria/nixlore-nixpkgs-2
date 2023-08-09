From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goldendict-ng: fix crash due to GLib error
Date: Wed, 09 Aug 2023 02:40:57 +0000
Message-ID: <247957.c1670570555@nixpkgs.nixlore.dev>
In-Reply-To: <247957@nixpkgs.nixlore.dev>
References: <247957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247957#issuecomment-1670570555
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it's indeed double double wrapped. I think it's because both `wrapQtAppsHook` and `wrapGAppsHook` are used here. But both hooks are necessary for this package. Is there a way to fix this issue?
