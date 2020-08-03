From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: split outputs to reduce closure
Date: Mon, 03 Aug 2020 13:00:38 +0000
Message-ID: <94560.c668009134@nixpkgs.nixlore.dev>
In-Reply-To: <94560@nixpkgs.nixlore.dev>
References: <94560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94560#issuecomment-668009134
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I was thinking the same thing, but it seems impossible to disable the creation of static libraries. Building the shared libraries only increases the closure, and the static libraries are still left in `${pjsip}/lib/`.
