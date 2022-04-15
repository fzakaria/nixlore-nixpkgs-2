From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 20:16:48 +0000
Message-ID: <168748.c1100371530@nixpkgs.nixlore.dev>
In-Reply-To: <168748@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#issuecomment-1100371530
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> autoPatchelf needs --always-add-libs or something, that would be adding the selected rpaths unconditionally

Yes, this is a great idea! I was thinking of something similar this morning. I'll try to look into this at some point. I think it would make a lot of people's lives a lot easier.
