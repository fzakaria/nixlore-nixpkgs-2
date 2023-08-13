From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 1.16.5 -> 1.17.0
Date: Sun, 13 Aug 2023 08:36:58 +0000
Message-ID: <248504.c1676282205@nixpkgs.nixlore.dev>
In-Reply-To: <248504@nixpkgs.nixlore.dev>
References: <248504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248504#issuecomment-1676282205
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey, I noticed that the paperless service is downloading nltk_data on startup.
I thought you might be interested by this PR that packages the nltk_data https://github.com/NixOS/nixpkgs/pull/248675
(it includes punkt, but not the other package you are using, but adding it should be trivial).
Just in case you are interested in removing that nltk_data downloading part at some point.
