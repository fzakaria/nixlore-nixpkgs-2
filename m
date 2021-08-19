From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: Fix issue with buildEnv using bin output
Date: Thu, 19 Aug 2021 16:41:08 +0000
Message-ID: <134818.c902071224@nixpkgs.nixlore.dev>
In-Reply-To: <134818@nixpkgs.nixlore.dev>
References: <134818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134818#issuecomment-902071224
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, just realised `outputsToInstall` should be in `meta`, can confirm this fixes the missing kernel module.
