From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Thu, 11 May 2023 07:16:12 +0000
Message-ID: <229472.c1543461029@nixpkgs.nixlore.dev>
In-Reply-To: <229472@nixpkgs.nixlore.dev>
References: <229472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229472#issuecomment-1543461029
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging!

BTW other packages have a hook that check there are no references to `/build` on a derivation output. I'm not sure why that wasn't working for python packages. Was it disabled? Or was it buggy? 🤔
