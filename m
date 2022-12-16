From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: init at 4.1.1
Date: Fri, 16 Dec 2022 20:19:38 +0000
Message-ID: <204031.c1355548054@nixpkgs.nixlore.dev>
In-Reply-To: <204031@nixpkgs.nixlore.dev>
References: <204031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204031#issuecomment-1355548054
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be a bug with version 3.10.1
Which results into segfault on screen share https://github.com/SpacingBat3/WebCord/issues/328
reverting to 3.10.0 fixes it 5db3ec23757c1582c161cd80f2cfa06bb9e9c683
