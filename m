From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Thu, 03 Dec 2020 15:34:07 +0000
Message-ID: <105573.c738082718@nixpkgs.nixlore.dev>
In-Reply-To: <105573@nixpkgs.nixlore.dev>
References: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-738082718
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since @uri-canva has identified 473b341 being the culprit for the same linker failure for bazel [here](https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-738012853), could anyone try to verify whether reverting the change to bintools-wrapper or manually adding the `-macosx_version_min 10.12` linker option back makes libmodplug build on darwin again?!
