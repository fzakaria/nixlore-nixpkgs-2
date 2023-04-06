From: "gunar" <gunar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at version 0.1.21
Date: Thu, 06 Apr 2023 17:58:02 +0000
Message-ID: <221090.c1499426606@nixpkgs.nixlore.dev>
In-Reply-To: <221090@nixpkgs.nixlore.dev>
References: <221090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221090#issuecomment-1499426606
X-GitHub-Login: gunar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for your explanation. Is there still something missing from this PR to make this work? I'm still not able to use this package neither [using fetchTarball](https://www.reddit.com/r/NixOS/comments/esa359/comment/fygx48t/?utm_source=reddit&utm_medium=web2x&context=3) nor [by importing it from the unstable channel](https://nixos.wiki/wiki/FAQ#How_can_I_install_a_package_from_unstable_while_remaining_on_the_stable_channel.3F). I can't reference it neither as `unstable.nodePackages.github-copilot-cli` (which I expected to work) nor as `unstable.github-copilot-cli` (which doesn't work, as expected). Thoughts? Is this working for you?
