From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Mon, 06 Jun 2022 10:29:35 +0000
Message-ID: <110270.c1147300318@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#issuecomment-1147300318
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a location prefix to #167319 and move to options to `services.nginx.virtualHost.….cgit` as well. #167319 should now do everything this PR does as well as git clone over http and proper settings order in cgitrc.
