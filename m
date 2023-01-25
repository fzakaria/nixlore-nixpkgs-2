From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Wed, 25 Jan 2023 17:34:17 +0000
Message-ID: <212328.c1403987291@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#issuecomment-1403987291
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just refactored a bunch of stuff so it's possible to use custom versions and have multiple versions of the engine in the repos. `flutter-engine` just links to `flutter-engineVersions.latest` which is the latest stable version we should use. This will be useful for programs which need different engine versions.
