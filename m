From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: build with gcc 11
Date: Sat, 21 Jan 2023 00:57:29 +0000
Message-ID: <211776.c1399108733@nixpkgs.nixlore.dev>
In-Reply-To: <211776@nixpkgs.nixlore.dev>
References: <211776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211776#issuecomment-1399108733
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I suspected Qt had something to do with it: another reason to not use `mkDerivation`.
The link issue seems to be of the same underlying issue: setting the same flag doesn't work, but I suspect because it's being ignored somehow.
