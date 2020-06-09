From: "laserbat" <laserbat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Tue, 09 Jun 2020 19:53:49 +0000
Message-ID: <89084.c641535417@nixpkgs.nixlore.dev>
In-Reply-To: <89084@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#issuecomment-641535417
X-GitHub-Login: laserbat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon unfortunately he is too busy to work on the build system right now. I offered him help, but he didn't seem to have the time.

And the build fails because you need to download VST SDK first, there's a script named get_vst_sdk.sh included in the LinuxVST folder.

Unfortunately Steinberg are really vigilant in DMCAing anybody who has this code in their repository, so it has to be downloaded every time before building.
