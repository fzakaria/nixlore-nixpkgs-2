From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balena-cli: 16.7.6 -> 17.0.0; Build from source
Date: Thu, 31 Aug 2023 09:34:08 +0000
Message-ID: <252281.c1700696731@nixpkgs.nixlore.dev>
In-Reply-To: <252281@nixpkgs.nixlore.dev>
References: <252281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252281#issuecomment-1700696731
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've reached some progress!
```
../src/darwin/REDiskList.h:21:9: fatal error: 'Foundation/Foundation.h' file not found
npm ERR! #import <Foundation/Foundation.h>
npm ERR!         ^~~~~~~~~~~~~~~~~~~~~~~~~
npm ERR! 1 error generated.
```
I pushed another fix attempt. Perhaps more Darwin specific `buildInputs` will be needed now. Naturally it will be much easier with 1st hand access to a Darwin machine. Until then:

@ofborg build balena-cli
