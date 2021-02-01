From: "iyefrat" <iyefrat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hum: broken -> unbroken
Date: Mon, 01 Feb 2021 13:44:24 +0000
Message-ID: <111538.c770867022@nixpkgs.nixlore.dev>
In-Reply-To: <111538@nixpkgs.nixlore.dev>
References: <111538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111538#issuecomment-770867022
X-GitHub-Login: iyefrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cdepillabout I uploaded a new revision to hackage that fixes this, it should work now. I initially checked it on git head that had looser version restrictions, hence the mixup. Although if my understanding of how all this works is correct, that might mean that it will only work here after the next hackage merge commit.
