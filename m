From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairo: 1.16.0 -> 1.17.8
Date: Sun, 26 Feb 2023 20:32:45 +0000
Message-ID: <218039.c1445460129@nixpkgs.nixlore.dev>
In-Reply-To: <218039@nixpkgs.nixlore.dev>
References: <218039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218039#issuecomment-1445460129
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we've looked at these CVEs in the past and concluded that they're only "exploitable" by making an application call cairo in a weird way. And if an attacker already has the ability to do that, there are far more malicious things they could do. Debatably a security issue at all..
