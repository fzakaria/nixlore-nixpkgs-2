From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove unmaintained/archived packages
Date: Tue, 05 Apr 2022 14:10:23 +0000
Message-ID: <167341.c1088753835@nixpkgs.nixlore.dev>
In-Reply-To: <167341@nixpkgs.nixlore.dev>
References: <167341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167341#issuecomment-1088753835
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [documentation](https://nixos.org/manual/nixpkgs/stable/#steps-to-remove-a-package-from-nixpkgs), you're supposed to add an alias, when removing a package. If the package has been marked broken or insecure or not evaluating for some other reason for an extended period of time, IMO this step can be skipped, but otherwise it seems reasonable.
