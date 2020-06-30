From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_testing_bcachefs: 5.3 -> 5.7
Date: Tue, 30 Jun 2020 01:20:15 +0000
Message-ID: <91749.c651460319@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749#issuecomment-651460319
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I currently don't use bcachefs much anymore (or at least not as my main filesystem).

If you're upgrading bcachefs, you should also fix the version at bcachefs-tools. On the same note, the latest commit of the source tree used in bcachefs-tools should be what bcachefs points towards for basic sanity. Note that it doesn't ensure that they work but that the tool/kernel is compatible.
