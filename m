From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balena-cli: 16.7.6 -> 17.0.0; Build from source
Date: Thu, 31 Aug 2023 06:07:19 +0000
Message-ID: <252281.c1700419491@nixpkgs.nixlore.dev>
In-Reply-To: <252281@nixpkgs.nixlore.dev>
References: <252281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252281#issuecomment-1700419491
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalebpace could you try it now? I added the `udev` dependency on the condition `!stdenv.isDarwin`
