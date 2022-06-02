From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyqt6: init
Date: Thu, 02 Jun 2022 04:12:05 +0000
Message-ID: <175510.c1144416165@nixpkgs.nixlore.dev>
In-Reply-To: <175510@nixpkgs.nixlore.dev>
References: <175510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175510#issuecomment-1144416165
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for supporting qmake, we used to have a hacky but working infrastructure in qt-5, fiddling with qmake caches and others, just need the man power to port that all over to qt-6. Or if simply specifying a `qt.conf` can make qmake happy, we do have https://github.com/NixOS/nixpkgs/pull/174306 brewing.
