From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix platforms
Date: Wed, 03 Aug 2022 09:34:11 +0000
Message-ID: <184598.c1203714194@nixpkgs.nixlore.dev>
In-Reply-To: <184598@nixpkgs.nixlore.dev>
References: <184598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184598#issuecomment-1203714194
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even better would be: `with platforms; [ x86_64-linux ]`. This would allow detecting typos more easily.
