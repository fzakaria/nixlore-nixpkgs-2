From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] transmission_4: init at 4.0.3
Date: Mon, 03 Jul 2023 09:09:03 +0000
Message-ID: <241146.c1617684234@nixpkgs.nixlore.dev>
In-Reply-To: <241146@nixpkgs.nixlore.dev>
References: <241146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241146#issuecomment-1617684234
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting this to build on x86_64-darwin will not be easy. transmission 4 needs macOS >= 10.14.6. The current build failure is due to some constants missing from the CommonCrypto headers.
