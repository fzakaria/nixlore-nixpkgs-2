From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 11.2.1 -> 12.0.3
Date: Tue, 23 Jun 2020 02:31:27 +0000
Message-ID: <91298.c647869253@nixpkgs.nixlore.dev>
In-Reply-To: <91298@nixpkgs.nixlore.dev>
References: <91298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91298#issuecomment-647869253
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce -- might be related to https://github.com/NixOS/nixpkgs/pull/82342, because I also get no serialization formats at all when building 11.2.1 from almost-master (`tokei 11.2.1 compiled without serialization formats.`).

cc @Ma27 -- do you have any ideas?
