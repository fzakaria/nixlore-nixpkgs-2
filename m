From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg{,_{4,5}}-headless: init
Date: Sun, 16 Oct 2022 13:27:47 +0000
Message-ID: <196263.c1279970187@nixpkgs.nixlore.dev>
In-Reply-To: <196263@nixpkgs.nixlore.dev>
References: <196263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196263#issuecomment-1279970187
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think of calling it `headless` instead? 

Essentially what you're building is a ffmpeg which doesn't come with dependencies that are only useful on a headed system rather than one that doesn't come with any, are you?

This would also be helpful for SDL bootstrap.
