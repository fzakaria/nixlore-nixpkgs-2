From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string context lost in `linkFarm`
Date: Sat, 14 May 2022 21:33:36 +0000
Message-ID: <173059.c1126814471@nixpkgs.nixlore.dev>
In-Reply-To: <173059@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059#issuecomment-1126814471
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But now giving an absolute out of store path with a space (which worked before) would break in weird ways
