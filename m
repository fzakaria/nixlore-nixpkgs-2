From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: 16.15.0 -> 16.15.1, 18.2.0 -> 18.3.0
Date: Mon, 06 Jun 2022 21:22:29 +0000
Message-ID: <175874.c1147945166@nixpkgs.nixlore.dev>
In-Reply-To: <175874@nixpkgs.nixlore.dev>
References: <175874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175874#issuecomment-1147945166
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey @nyanloutre @minijackson @purcell @jojosch
> 
> Somehow [e6188b6](https://github.com/NixOS/nixpkgs/commit/e6188b65767b0cbce493dc9724e55ca005284331) broke the build of `jellyfin-web`.
> 
> I'm not sure _why_, but I did bisect it to break in this commit. The same problem exists on hydra since 3 days ago: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.jellyfin-web.x86_64-linux

https://github.com/NixOS/nixpkgs/issues/176127
