From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spring Boot CLI is not able to install extensions
Date: Fri, 21 Aug 2020 02:10:11 +0000
Message-ID: <94778.c677998031@nixpkgs.nixlore.dev>
In-Reply-To: <94778@nixpkgs.nixlore.dev>
References: <94778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94778#issuecomment-677998031
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the submitting this issue. One way I think this could be addressed is by packaging the extentions in nix and allowing them to be added to the spring-boot-cli expression as an override or a nix module.

Im not sure we could get the `install` and `uninstall` commands to work unless there is a way to change the dir used.
