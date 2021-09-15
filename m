From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install-tools: Fix handling of the -I flag
Date: Wed, 15 Sep 2021 09:30:46 +0000
Message-ID: <136124.c919856950@nixpkgs.nixlore.dev>
In-Reply-To: <136124@nixpkgs.nixlore.dev>
References: <136124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136124#issuecomment-919856950
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think most programs have priority in descending order:
1. Command line parameters
2. Environment variables
3. Config files
