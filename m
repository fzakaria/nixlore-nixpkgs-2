From: "uri3643" <uri3643@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [tor-browser] Proxy server refusing connections
Date: Thu, 20 Jul 2023 04:45:24 +0000
Message-ID: <219750.c1643164969@nixpkgs.nixlore.dev>
In-Reply-To: <219750@nixpkgs.nixlore.dev>
References: <219750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219750#issuecomment-1643164969
X-GitHub-Login: uri3643
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default, the service runs on port 9050 and the control port on 9051. This is configured in the torrc file:
https://github.com/torproject/tor/blob/main/src/config/torrc.sample.in

Your firewall may be blocking some of these ports bound by default to localhost which normally point to 127.0.0.1
