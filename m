From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenAL gives wrong include and libs path with pkg-config
Date: Thu, 08 Sep 2022 15:58:48 +0000
Message-ID: <167528.c1240913363@nixpkgs.nixlore.dev>
In-Reply-To: <167528@nixpkgs.nixlore.dev>
References: <167528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167528#issuecomment-1240913363
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does search-out.patch actually apply? The code in 1.22.2 is different, so it's very surprising if it applies cleanly. It's possible to set `-DALSOFT_SEARCH_INSTALL_DATADIR=ON` instead of the patch.
