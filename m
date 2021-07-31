From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvarlink: init at 22
Date: Sat, 31 Jul 2021 13:54:58 +0000
Message-ID: <131955.c890352200@nixpkgs.nixlore.dev>
In-Reply-To: <131955@nixpkgs.nixlore.dev>
References: <131955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131955#issuecomment-890352200
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the package already has its own tests and r-ryantm updates packages withhout a passthru too #130908

The update via repology metainformation only works if other repos package the update first. Are you aware of any "Best Practices" around update script usage?

Regarding the test: How would anything know what binary to execute to do the version check?
