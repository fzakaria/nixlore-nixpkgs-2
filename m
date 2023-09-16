From: "dantleech" <dantleech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Sat, 16 Sep 2023 14:48:36 +0000
Message-ID: <255253.c1722245834@nixpkgs.nixlore.dev>
In-Reply-To: <255253@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#issuecomment-1722245834
X-GitHub-Login: dantleech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it probably won't happen soon, as I should probably automate the generation of the lock file as otherwise it's "works on my machine"? (I.e. you'll pin the PHP version to something, but that won't always correlate to the versionvthta I generate the lock file). But PHPBench has a PHAR - is that a worse option?

Also another consideration is that PHPBench will spawn a PHP process to benchmark the code, but that PHP process should be the one in the developers env. (I.e. wjth same versuon, extensions, etc). so unsure how this will work with NixOS.
