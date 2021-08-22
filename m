From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stockfish with extra cpu features
Date: Sun, 22 Aug 2021 08:26:04 +0000
Message-ID: <135222.c903232878@nixpkgs.nixlore.dev>
In-Reply-To: <135222@nixpkgs.nixlore.dev>
References: <135222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135222#issuecomment-903232878
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of multiple attributes, I'd personally go for `stockfish.override { someParameter = something; }` and that parameter would be defaulted based on `hostPlatform.fooSupport`.
