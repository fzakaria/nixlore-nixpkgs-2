From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipopt package is missing its binary
Date: Sat, 26 Feb 2022 12:43:06 +0000
Message-ID: <161858.c1052115973@nixpkgs.nixlore.dev>
In-Reply-To: <161858@nixpkgs.nixlore.dev>
References: <161858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161858#issuecomment-1052115973
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse It appears that the binary `ipopt` requires AMPL, a commercial package, which is not packaged in nixpkgs. 
See: https://coin-or.github.io/Ipopt/INTERFACES.html
