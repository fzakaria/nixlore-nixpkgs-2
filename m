From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/home-assistant: NixOS is an unsupported installation method
Date: Tue, 15 Jun 2021 16:50:53 +0000
Message-ID: <126895.c861664096@nixpkgs.nixlore.dev>
In-Reply-To: <126895@nixpkgs.nixlore.dev>
References: <126895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126895#issuecomment-861664096
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some logic in `parse-requirements.py` must be wrong if this actually changes the number of supported components.
EDIT: It doesn't. @mweinelt just compared this PR's head with master.
