From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.29.79 -> 1.30.86
Date: Fri, 01 Oct 2021 19:44:19 +0000
Message-ID: <139839.c932504487@nixpkgs.nixlore.dev>
In-Reply-To: <139839@nixpkgs.nixlore.dev>
References: <139839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139839#issuecomment-932504487
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@buckley310 I haven't created a backport for this. Not sure if it's worth it, the latest version (1.30.86) is already vulnerable again (CVE-2021-37975 and CVE-2021-37976), so expect another security update to be released within the next days. I'd suggest to backport that version then.
