From: "jesskay" <jesskay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xivlauncher: closure does not include aria2
Date: Tue, 07 Mar 2023 22:25:54 +0000
Message-ID: <220065.c1458957478@nixpkgs.nixlore.dev>
In-Reply-To: <220065@nixpkgs.nixlore.dev>
References: <220065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220065#issuecomment-1458957478
X-GitHub-Login: jesskay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(My gut instinct here is that the process of compiling to CLR is, as an unintentional side effect, obfuscating the path enough that nix doesn't pick up on it, but I'm not sure how I'd go about verifying that, nor how to get nix to pick up the path anyway.)
