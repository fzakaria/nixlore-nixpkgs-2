From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: fix static build
Date: Sat, 04 Dec 2021 14:54:51 +0000
Message-ID: <147600.c986040393@nixpkgs.nixlore.dev>
In-Reply-To: <147600@nixpkgs.nixlore.dev>
References: <147600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147600#issuecomment-986040393
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious if the other PR satisfies, this, it will be in staging-next soon

It did, I rebased this PR on latest staging and fixed the last build issues. I just had to disable one test because it was using libdl.
