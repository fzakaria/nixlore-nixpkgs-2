From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: pin aiounifi to v28
Date: Mon, 01 Nov 2021 16:46:01 +0000
Message-ID: <144119.c956397508@nixpkgs.nixlore.dev>
In-Reply-To: <144119@nixpkgs.nixlore.dev>
References: <144119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144119#issuecomment-956397508
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am overriding the package to add the mysql driver, which removes the default `doInstallCheck = false;` I was thinking that it only builds the package with the components that are needed, but it looks like it always builds with everything from component-packages.nix anyways.
