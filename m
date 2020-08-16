From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: Correct dependencies and make wrapper
Date: Sun, 16 Aug 2020 17:21:00 +0000
Message-ID: <94537.c674553252@nixpkgs.nixlore.dev>
In-Reply-To: <94537@nixpkgs.nixlore.dev>
References: <94537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94537#issuecomment-674553252
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changed the way it is wrapped and adopted the above suggestions.
@ofborg eval
@ofborg build python36Packages.pyspread python37Packages.pyspread python38Packages.pyspread python39Packages.pyspread pyspread-app
