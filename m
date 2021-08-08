From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] wolfssl: add patches for CVE-2021-37155
Date: Sun, 08 Aug 2021 16:35:00 +0000
Message-ID: <133154.c894822636@nixpkgs.nixlore.dev>
In-Reply-To: <133154@nixpkgs.nixlore.dev>
References: <133154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133154#issuecomment-894822636
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also identified the fix for wolfssl's _next_ listed vulnerability (which has yet to be assigned a CVE) as https://github.com/wolfSSL/wolfssl/pull/4211/commits/f93083be72a3b3d956b52a7ec13f307a27b6e093, which applies and works fine (and I have a lot of confidence in its validity through reading the source), but I don't know if we should wait for a cve id before we go ahead with that? We'd only need to come back and fix its patch name later to stop the tools bugging us...
