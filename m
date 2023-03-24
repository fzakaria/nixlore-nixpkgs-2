From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.pysam: Fix build
Date: Fri, 24 Mar 2023 16:47:28 +0000
Message-ID: <222906.c1483108321@nixpkgs.nixlore.dev>
In-Reply-To: <222906@nixpkgs.nixlore.dev>
References: <222906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222906#issuecomment-1483108321
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure on darwin appears to be because of https://github.com/pysam-developers/pysam/issues/1154 and is fixed by https://github.com/pysam-developers/pysam/pull/1147
