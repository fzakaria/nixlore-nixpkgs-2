From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkd-dispatcher does not work due to incorrect permissions
Date: Wed, 01 Mar 2023 09:04:34 +0000
Message-ID: <218930.c1449629045@nixpkgs.nixlore.dev>
In-Reply-To: <218930@nixpkgs.nixlore.dev>
References: <218930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218930#issuecomment-1449629045
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report! I'm thinking about adding a rules option to the networkd-dispatcher module so this might solve your issue https://github.com/NixOS/nixpkgs/pull/218633
