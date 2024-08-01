From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] aws-client-vpn: init at 1.0.0
Date: Thu, 01 Aug 2024 09:41:17 +0000
Message-ID: <128262.c2262606578@nixpkgs.nixlore.dev>
In-Reply-To: <128262@nixpkgs.nixlore.dev>
References: <128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128262#issuecomment-2262606578
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PolarizedIons very unlikely your timeouts are related to awsvpnclient, rather your infra changes..

archived != broken :wink: I archived the repo since I don't use AWS VPN anymore. If you pin the version of openvpn in awsvpnclient you should be safe. Packaging bunch of unsupported forks into nixpkgs doesn't really make sense, that's why I created this flake in the first place.
