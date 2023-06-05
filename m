From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffsend segfaults after upload
Date: Mon, 05 Jun 2023 19:31:44 +0000
Message-ID: <235936.c1577360781@nixpkgs.nixlore.dev>
In-Reply-To: <235936@nixpkgs.nixlore.dev>
References: <235936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235936#issuecomment-1577360781
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I have performed a bisection on nixpkgs and the regression was introduced in 63f869f5ff10b570fcf3a0d002a7aa25938f6f9f, so I just wanted to check that it could work with the latest rustc
