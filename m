From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.httpie-ntlm: init at 1.0.2
Date: Wed, 11 May 2022 11:56:10 +0000
Message-ID: <169302.c1123652220@nixpkgs.nixlore.dev>
In-Reply-To: <169302@nixpkgs.nixlore.dev>
References: <169302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169302#issuecomment-1123652220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I know what the problem is: You are using httpie which is outside of python3Packages. You cannot draw httpie in like that. I think the best solution is to move the plugin out of python3Packages or httpie back in.
