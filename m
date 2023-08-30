From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-workspaces: 4.6.0.4187 -> 2023.0.4395
Date: Wed, 30 Aug 2023 11:28:33 +0000
Message-ID: <251976.c1698982008@nixpkgs.nixlore.dev>
In-Reply-To: <251976@nixpkgs.nixlore.dev>
References: <251976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251976#issuecomment-1698982008
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wow, [Ubuntu 20.04 will apparently keep using OpenSSL 1.1.1 even after OpenSSL's EOL](https://answers.launchpad.net/ubuntu/+source/openssl/+question/706785).

Correct, that's how long term support typically works - they backport fixes rather than upgrade packages. This means 22.04 will be the only LTS release supported by Amazon workspaces with the new openssl.
