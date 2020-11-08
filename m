From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkl: fix .pc file, add test
Date: Sun, 08 Nov 2020 16:17:53 +0000
Message-ID: <103005.c723614537@nixpkgs.nixlore.dev>
In-Reply-To: <103005@nixpkgs.nixlore.dev>
References: <103005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103005#issuecomment-723614537
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks nice, ty as always for increasing the amount of automation we have here.  

I wonder if the generic pkg-config checker could be enhances to run something like `pkg-config --cflags --libs *.pc` and verify all the paths on `-L/foo -I/bar` actually exist ...
