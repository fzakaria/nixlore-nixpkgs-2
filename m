From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: Fix extension path. Fixes NoScript.
Date: Thu, 12 Nov 2020 16:04:32 +0000
Message-ID: <103570.c726172168@nixpkgs.nixlore.dev>
In-Reply-To: <103570@nixpkgs.nixlore.dev>
References: <103570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103570#issuecomment-726172168
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference, the folder used here is ESR specific and currently documented here: https://support.mozilla.org/en-US/kb/deploying-firefox-with-extensions

Thanks!  I added this link to the buildCommand comment to aid future maintainers.  (I just found this path with strace.  Good to know that it's officially supported.  :)
