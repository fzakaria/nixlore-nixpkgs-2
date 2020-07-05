From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chocolate-doom: fixed CVE-2020-14983
Date: Sun, 05 Jul 2020 12:14:51 +0000
Message-ID: <92235.c653881397@nixpkgs.nixlore.dev>
In-Reply-To: <92235@nixpkgs.nixlore.dev>
References: <92235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92235#issuecomment-653881397
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually it looks like 3.0.1 has both patches applied, so there's nothing to be done here. Considering this is a security issue, is 20.03 going to get 3.0.1 backported?

https://github.com/chocolate-doom/chocolate-doom/blob/chocolate-doom-3.0.1/src/d_loop.c#L427
