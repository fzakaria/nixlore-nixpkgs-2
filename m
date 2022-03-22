From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hoogleLocal: build database locally
Date: Tue, 22 Mar 2022 21:59:48 +0000
Message-ID: <165337.c1075684044@nixpkgs.nixlore.dev>
In-Reply-To: <165337@nixpkgs.nixlore.dev>
References: <165337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165337#issuecomment-1075684044
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I understand the `preferLocalBuild`.

But what’s the benefit from disabling substitutes? I mean if we have a hash match we have a hash match, right? Or is simply downloading the db slower than building it locally?
