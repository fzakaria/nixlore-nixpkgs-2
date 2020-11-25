From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: fix aliases
Date: Wed, 25 Nov 2020 20:54:34 +0000
Message-ID: <104796.c733941183@nixpkgs.nixlore.dev>
In-Reply-To: <104796@nixpkgs.nixlore.dev>
References: <104796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104796#issuecomment-733941183
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to rebuild my `home-manager` config which included the old `ms-vscode.cpptools` extension by doing `home-manager -I nixpkgs=$PWD switch`. I think this is good to merge
