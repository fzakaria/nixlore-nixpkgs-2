From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeltachat: unstable-2021-07-17 -> unstable-2021-08-02
Date: Tue, 03 Aug 2021 15:25:07 +0000
Message-ID: <132427.c891940225@nixpkgs.nixlore.dev>
In-Reply-To: <132427@nixpkgs.nixlore.dev>
References: <132427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132427#issuecomment-891940225
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's not update libdeltachat to a test release, this would also break deltachat-desktop once https://github.com/NixOS/nixpkgs/pull/130561 is merged. I will instead use 1.58.0 for kdeltachat only.
