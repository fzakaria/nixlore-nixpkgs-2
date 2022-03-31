From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudnn fails to download
Date: Thu, 31 Mar 2022 11:02:36 +0000
Message-ID: <166444.c1084425378@nixpkgs.nixlore.dev>
In-Reply-To: <166444@nixpkgs.nixlore.dev>
References: <166444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166444#issuecomment-1084425378
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.../redist/cudnn/v${ver}` URLs work again, it must've been a temporary outage on NVIDIA's part.
But this only demonstrates that in terms of reliability, cudnn _needs_ to be cached, no matter how confusing the license is
