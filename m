From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retroarch: 1.9.2 -> 1.9.13.2
Date: Fri, 19 Nov 2021 19:24:04 +0000
Message-ID: <146577.c974345410@nixpkgs.nixlore.dev>
In-Reply-To: <146577@nixpkgs.nixlore.dev>
References: <146577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146577#issuecomment-974345410
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I looked through `retroarch` a bit and agree with the conclusions you came to. Unfortunate, but I think this software requires a `programs.retroarch` to work properly. This makes me wonder if `programs.retroarch.cores` as an option would be a better fit than `retroarch.withPackages` as a package... :thinking:
