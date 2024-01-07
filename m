From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Sun, 07 Jan 2024 22:43:41 +0000
Message-ID: <247256.c1880202492@nixpkgs.nixlore.dev>
In-Reply-To: <247256@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#issuecomment-1880202492
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the interactive test driver to actually check if the module is working.

In the VM it's actually stuttering a lot but it works. The VM initially only have 1GB of ram allocated, no GPU acceleration and probably only one CPU core allocated so I guess it's understandable.

![image](https://github.com/NixOS/nixpkgs/assets/15693688/c90d969a-7253-47b6-afbb-91a077d7b65c)
