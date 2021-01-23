From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mitmproxy: 5.3.0 -> 6.0.2
Date: Sat, 23 Jan 2021 21:02:45 +0000
Message-ID: <110091.c766178484@nixpkgs.nixlore.dev>
In-Reply-To: <110091@nixpkgs.nixlore.dev>
References: <110091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110091#issuecomment-766178484
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance there are some install requirements are missing at least [`publicsuffix2`](https://github.com/mitmproxy/mitmproxy/blob/master/setup.py#L92) and [`h11`](https://github.com/mitmproxy/mitmproxy/blob/master/setup.py#L76). I have not check if those are indirect deps but I still think that we should add them to avoid installation issues in case the used module is dropping them.
