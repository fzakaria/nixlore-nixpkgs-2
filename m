From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoSubmodule with runVend gets stuck in a loop and eats all my disk space when trying to package Filecoin
Date: Tue, 24 Nov 2020 02:51:31 +0000
Message-ID: <104691.c732572488@nixpkgs.nixlore.dev>
In-Reply-To: <104691@nixpkgs.nixlore.dev>
References: <104691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104691#issuecomment-732572488
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I still suspect vend - if I `runVend = false`, then compilation obviously fails, but it does start compiling.

That specific replace directive might be causing these issues, but they are cropping up in vend
