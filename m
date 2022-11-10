From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 6.0.6
Date: Thu, 10 Nov 2022 14:41:26 +0000
Message-ID: <200379.c1310394347@nixpkgs.nixlore.dev>
In-Reply-To: <200379@nixpkgs.nixlore.dev>
References: <200379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200379#issuecomment-1310394347
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The most painful bug that must be fixed before this even dares to get merged, is the fact that it stores paths to the nix store in its own database, that if they were to be garbage collected would leave the program in a permanently damaged state until you re-installed it. The details of that bug would be here https://github.com/NixOS/nixpkgs/pull/141822#issuecomment-967516286
