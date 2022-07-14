From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build gnumake with guile Support
Date: Thu, 14 Jul 2022 07:02:54 +0000
Message-ID: <181188.c1184072698@nixpkgs.nixlore.dev>
In-Reply-To: <181188@nixpkgs.nixlore.dev>
References: <181188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181188#issuecomment-1184072698
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround seems to be to inline `expect`'s patch to avoid external fetch.

The proper fix would probably be to force `guileSupport = false;` for bootstrap dependencies. I'll try to do it, but don't guarantee if I succeed.
