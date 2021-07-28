From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.10.2 -> 1.12.0
Date: Wed, 28 Jul 2021 04:50:54 +0000
Message-ID: <131739.c888007885@nixpkgs.nixlore.dev>
In-Reply-To: <131739@nixpkgs.nixlore.dev>
References: <131739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131739#issuecomment-888007885
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.12.1 fixes a fairly severe DNS bug, but affecting a small number of people. I would abort backporting 1.12.0 and do 1.12.1 instead.
