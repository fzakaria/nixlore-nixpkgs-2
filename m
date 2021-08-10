From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: #127693
Date: Tue, 10 Aug 2021 14:58:30 +0000
Message-ID: <127711.c896101837@nixpkgs.nixlore.dev>
In-Reply-To: <127711@nixpkgs.nixlore.dev>
References: <127711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127711#issuecomment-896101837
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the assertion, that's great!

I suspect it needs build-during-evaluation, which is a problematic thing to use in NixPkgs... though at least this shouldn't be weighting on Hydra due to being unfree anyway.
