From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: direwolf does not build: libgps API version might be incompatible
Date: Thu, 30 Sep 2021 17:15:56 +0000
Message-ID: <140059.c931512515@nixpkgs.nixlore.dev>
In-Reply-To: <140059@nixpkgs.nixlore.dev>
References: <140059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140059#issuecomment-931512515
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. Someone else had pointed this out the other day and I had been looking into it. The current stable version of direwolf doesn't support the latest version of gpsd, but that may only be because of the version check that we could override with a patch until it is fixed upstream. Will try to open a PR when I get a chance, but need to test out my theory first.
