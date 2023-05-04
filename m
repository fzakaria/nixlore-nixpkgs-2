From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Thu, 04 May 2023 14:37:19 +0000
Message-ID: <226671.c1534898365@nixpkgs.nixlore.dev>
In-Reply-To: <226671@nixpkgs.nixlore.dev>
References: <226671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226671#issuecomment-1534898365
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested why it fixes this error though as this rather looks like fallout from the libxcrypt migration?

The solution to the issue at hand should be to have libxcrypt-legacy or check whether we actually still need to symlink it in the first place.
