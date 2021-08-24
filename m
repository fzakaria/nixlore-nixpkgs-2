From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: split outputs
Date: Tue, 24 Aug 2021 12:23:35 +0000
Message-ID: <135343.c904591528@nixpkgs.nixlore.dev>
In-Reply-To: <135343@nixpkgs.nixlore.dev>
References: <135343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135343#issuecomment-904591528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building ``plasma5Packages.kio`` which failed at building gpgme because some none utf-8 got send over the remote protocol. Should be fixed in the next nixUnstable version.
