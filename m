From: "kelszo" <kelszo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluetooth low energy devices stopped working on newer linux kernels (6.4)
Date: Thu, 27 Jul 2023 12:19:48 +0000
Message-ID: <242313.c1653504839@nixpkgs.nixlore.dev>
In-Reply-To: <242313@nixpkgs.nixlore.dev>
References: <242313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242313#issuecomment-1653504839
X-GitHub-Login: kelszo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a similar problem where bluetooth LE stopped working and I couldn't find my keyboard. I was also running kernel version 6.4. Downgrading the kernel to 6.1 solved it for me.
