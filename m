From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: update payload request and URL of download
Date: Sun, 30 Jul 2023 15:16:46 +0000
Message-ID: <246074.c1657198696@nixpkgs.nixlore.dev>
In-Reply-To: <246074@nixpkgs.nixlore.dev>
References: <246074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246074#issuecomment-1657198696
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be able to drop the curl command soon, but if the output hash is set to be the same, it will use the cached result from prior. So if you manually change the hash to force a rebuild or use no-cache then it will re download the file
