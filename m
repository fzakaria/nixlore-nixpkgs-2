From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Improve `generators.toPretty`
Date: Wed, 23 Sep 2020 13:15:21 +0000
Message-ID: <97133.c697356742@nixpkgs.nixlore.dev>
In-Reply-To: <97133@nixpkgs.nixlore.dev>
References: <97133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97133#issuecomment-697356742
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose eventually we'd want this to be a builtin function in Nix, since it's needed in the UI anyway, and it's easier on the C++ side to handle circular values etc.
