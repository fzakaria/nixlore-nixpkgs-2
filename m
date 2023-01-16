From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 23:47:43 +0000
Message-ID: <206995.c1384677024@nixpkgs.nixlore.dev>
In-Reply-To: <206995@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#issuecomment-1384677024
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this fully resolves the hydra limit issue with rocFFT, or if it needs work since I have no way of testing whether or not hydra will accept this, but theoretically it should work, in the same way miopen's kdbs do.
Also I temporarily disabled Werror on elfutils locally to make sure rocgdb builds, and it does.
