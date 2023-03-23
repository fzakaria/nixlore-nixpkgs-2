From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 23 Mar 2023 02:05:33 +0000
Message-ID: <222273.c1480480076@nixpkgs.nixlore.dev>
In-Reply-To: <222273@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#issuecomment-1480480076
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katanallama yes, the offending line is https://github.com/openai/triton/blob/3239c93a934d3e8d431da00d9076e7f9b6d7f69d/python/triton/compiler.py#L1513

I think I'm just going to patch it for now
