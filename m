From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fira: remove Fira Mono
Date: Mon, 10 Apr 2023 12:03:41 +0000
Message-ID: <222714.c1501740612@nixpkgs.nixlore.dev>
In-Reply-To: <222714@nixpkgs.nixlore.dev>
References: <222714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222714#issuecomment-1501740612
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliasing `fira-mono` to `fira` will result in `fira-mono` bringing `FiraSans*.ttf`, which is unexpected.

The proper fix is to drop one of the two, and human intervention is required in both case. And dropping `fira` is just better.
