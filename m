From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-08-11
Date: Mon, 14 Aug 2023 15:48:32 +0000
Message-ID: <248496.c1677593025@nixpkgs.nixlore.dev>
In-Reply-To: <248496@nixpkgs.nixlore.dev>
References: <248496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248496#issuecomment-1677593025
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`grpc` failed `x86_64-darwin`: https://hydra.nixos.org/build/231544801/nixlog/1

I'm not sure how to resolve, maybe `-mmacosx-version-min=10.14` does the trick (@marsam?)
