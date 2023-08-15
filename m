From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: 115.0.5790.170 rendering issues
Date: Tue, 15 Aug 2023 13:05:29 +0000
Message-ID: <249325.c1678906743@nixpkgs.nixlore.dev>
In-Reply-To: <249325@nixpkgs.nixlore.dev>
References: <249325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249325#issuecomment-1678906743
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might need to remove your GPU cache after an update (it can usually be found at `~/.config/chromium/Default/GPUCache/`)
