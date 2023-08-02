From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jenkins package does not help me run jenkins
Date: Wed, 02 Aug 2023 13:42:27 +0000
Message-ID: <246780.c1662238692@nixpkgs.nixlore.dev>
In-Reply-To: <246780@nixpkgs.nixlore.dev>
References: <246780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246780#issuecomment-1662238692
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, if you're using NixOS, you can use the [Jenkins module](https://search.nixos.org/options?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=services.jenkins).  This makes it as simple as adding `services.jenkins.enable = true;` to your config.

If you're not using NixOS, the module still serves as a [good reference](https://github.com/NixOS/nixpkgs/blob/3338fc15d67bc4f3257697d5fd83df0cdc768e3c/nixos/modules/services/continuous-integration/jenkins/default.nix#L229) for how to use the package.
