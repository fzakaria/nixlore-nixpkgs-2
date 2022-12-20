From: "jakobkukla" <jakobkukla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apktool fails to build due to androidenv/build-tools failing
Date: Tue, 20 Dec 2022 15:43:09 +0000
Message-ID: <206678.c1359587774@nixpkgs.nixlore.dev>
In-Reply-To: <206678@nixpkgs.nixlore.dev>
References: <206678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206678#issuecomment-1359587774
X-GitHub-Login: jakobkukla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was another case of the same problem. I've fixed that one in https://github.com/NixOS/nixpkgs/commit/14c7a301611eca4c104765b29ad8706fb0cdecf9. Your flake does build for me now on master (after changing `buildToolsVersion` to 33.0.0, since 33.0.1 is currently not in androidenv's repo.json file).
