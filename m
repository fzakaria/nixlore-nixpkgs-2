From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessively long environment variables in kde plasma
Date: Thu, 24 Sep 2026 18:46:11 +0000
Message-ID: <126590.c5820118734@nixpkgs.nixlore.dev>
In-Reply-To: <126590@nixpkgs.nixlore.dev>
References: <126590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-5820118734
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a module for this that doesn't rebuild plasma, as a workaround until a proper fix exists: [laminix](https://github.com/jackboykin/laminix). It rebuilds only the wrappers, without the per-dependency paths, and links those files into the system profile.
