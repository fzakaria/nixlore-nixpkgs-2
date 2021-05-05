From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package update not working
Date: Wed, 05 May 2021 16:35:17 +0000
Message-ID: <121808.c832837690@nixpkgs.nixlore.dev>
In-Reply-To: <121808@nixpkgs.nixlore.dev>
References: <121808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121808#issuecomment-832837690
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is what broke it: https://github.com/NixOS/nixpkgs/commit/c4d8bd324f2733d8706e932052bb3f2e50d64ed4#diff-c5bd73865d2247e00b3f9c7114f2a739324a6b69aa6981514ec922f740c25872

@peti any ideas on how to make this change compatible with the cran refresh process?
