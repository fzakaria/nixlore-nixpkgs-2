From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.binfmt.emulatedSystems = [ "aarch64-linux" ] makes nixOS unusable and unbootable, Too many levels of symbolic links
Date: Mon, 26 Jun 2023 04:41:18 +0000
Message-ID: <239806.c1606582104@nixpkgs.nixlore.dev>
In-Reply-To: <239806@nixpkgs.nixlore.dev>
References: <239806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239806#issuecomment-1606582104
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm probably not the one to notify, but honestly, I've never tried or dared to put the native platform in `boot.binfmt.emulatedSystems`. It seems that this should be explicitly forbidden?
