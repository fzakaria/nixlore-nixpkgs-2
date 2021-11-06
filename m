From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] glibc: 2.33-108 -> 2.34-115
Date: Sat, 06 Nov 2021 11:13:30 +0000
Message-ID: <133431.c962435852@nixpkgs.nixlore.dev>
In-Reply-To: <133431@nixpkgs.nixlore.dev>
References: <133431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133431#issuecomment-962435852
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the last Hydra eval there was a networkmanager regression that appears to stem from staging. Just rebased locally and it seems gone. Currently checking if stdenv builds fine, then I'd push and start a new eval.

I think most of the breaking things should be fixed then, so this is mergable in principle (but obviously has to wait until the feature-freeze period is finished).
