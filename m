From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-zstandard fails to install
Date: Thu, 02 Jul 2020 19:35:27 +0000
Message-ID: <92075.c653186361@nixpkgs.nixlore.dev>
In-Reply-To: <92075@nixpkgs.nixlore.dev>
References: <92075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92075#issuecomment-653186361
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3b4df94aeb6e215085d08e3d5b0edc1313b9f584 should solve your issue. Note, however, you cannot use `zstandard` and `zstd` in one environment because of this naming clash. `zstandard` upstream needs to fix this.
