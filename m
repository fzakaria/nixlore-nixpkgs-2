From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Webapp Manager
Date: Fri, 27 Jan 2023 21:55:29 +0000
Message-ID: <212089.c1407115282@nixpkgs.nixlore.dev>
In-Reply-To: <212089@nixpkgs.nixlore.dev>
References: <212089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212089#issuecomment-1407115282
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to avoid electron, and patching this is too much work, I guess that app is really not doing that much over all. You can create desktop files with browser profiles yourself https://github.com/linuxmint/webapp-manager/blob/aab427a9d4ce96a47f90f22a552ea37fda5ca970/usr/lib/webapp-manager/common.py#L264
But in that case it's more or less electron in that sense, that each "app" is separate process and memory, so quite big things anyway.

Check if firefox app containers it's not enough for what you are trying to do. I use app containers + extension to automatically switch per domain and kinda works.
