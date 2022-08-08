From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Synpatics touchpad missing with kernel 5.19
Date: Mon, 08 Aug 2022 16:00:09 +0000
Message-ID: <185623.c1208312099@nixpkgs.nixlore.dev>
In-Reply-To: <185623@nixpkgs.nixlore.dev>
References: <185623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185623#issuecomment-1208312099
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So that did it. I didn't need to specify the list of modules, only add the
kernel option.
