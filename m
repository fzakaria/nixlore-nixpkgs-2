From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblinear: fix static build
Date: Tue, 07 Sep 2021 06:49:05 +0000
Message-ID: <136849.c914038070@nixpkgs.nixlore.dev>
In-Reply-To: <136849@nixpkgs.nixlore.dev>
References: <136849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136849#issuecomment-914038070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid this clashed with https://github.com/NixOS/nixpkgs/pull/134923

I couldn't immediately see how fix liblinear without `static.nix`... @elohmeier + @Ericson2314:  can you look into that?  This PR's change effectively disappeared as of commit 09f5763, i.e. in the `staging-next` branch at this moment.  (I don't think it can get merged to `master` for the next few days.)
