From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [20.09] brave: 1.15.76 -> 1.17.73
Date: Mon, 07 Dec 2020 15:52:15 +0000
Message-ID: <103658.c740004601@nixpkgs.nixlore.dev>
In-Reply-To: <103658@nixpkgs.nixlore.dev>
References: <103658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103658#issuecomment-740004601
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JeffLabonte I wouldn't wait on this... 1.16.72 and below has some memory corruption vulnerabilities in it. CVE-2020-8276 is pretty minor in my view. I would bump this to at least 1.16.76 (I would do 1.17) and push it through now.
