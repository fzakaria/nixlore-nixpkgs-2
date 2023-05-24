From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen-0_56-kernel: init at 0.56.0
Date: Wed, 24 May 2023 21:44:15 +0000
Message-ID: <233838.c1561964911@nixpkgs.nixlore.dev>
In-Reply-To: <233838@nixpkgs.nixlore.dev>
References: <233838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233838#issuecomment-1561964911
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using a rust-enabled kernel on my M1 macbook every day.
So far I always went the route of patching the kernel for compatibility with whatever rust-bindgen was available in nixpkgs, and I think I would prefer that here too.
Usually it's small changes like flags being renamed that break the compatibility.
