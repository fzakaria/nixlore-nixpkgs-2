From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: soapui: 5.5.0 does not work with jdk15
Date: Wed, 24 Mar 2021 15:18:54 +0000
Message-ID: <117477.c805914361@nixpkgs.nixlore.dev>
In-Reply-To: <117477@nixpkgs.nixlore.dev>
References: <117477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117477#issuecomment-805914361
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround while this is open: `nix-shell -p 'soapui.override { jdk = jdk8; maven = maven.override { jdk = jdk8; }; }'`
