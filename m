From: "leonvonrabenmond" <leonvonrabenmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quarto: init at 1.1.189
Date: Tue, 06 Sep 2022 19:17:44 +0000
Message-ID: <186697.c1238555952@nixpkgs.nixlore.dev>
In-Reply-To: <186697@nixpkgs.nixlore.dev>
References: <186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186697#issuecomment-1238555952
X-GitHub-Login: leonvonrabenmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure if it will work with all features. It does not find the jupyter or R environment.
> 
> I have some struggle with patching the files to work as expected. The last 2 weeks I have no success with adaption.

I have been playing around with your current patch and I encountered the same issue. Funnily enough, I found that if you add jupyter separately in a `nix-shell` it works perfectly fine, but when in the enviornment, it somehow can't seem to find it..
