From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Fri, 01 Jul 2022 22:55:13 +0000
Message-ID: <179817.r1026684480@nixpkgs.nixlore.dev>
In-Reply-To: <179817@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#pullrequestreview-1026684480
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this! :) I left a few suggestions I had, maybe they'll be helpful. Also, I was wondering if there's a reason we can't use `rustPlatform.buildRustPackage` here? I'm guessing it has something to do with the fact that ninja is used too, but I thought I'd ask just in case.
