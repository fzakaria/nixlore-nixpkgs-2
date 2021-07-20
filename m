From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lha: init at 2021-01-07
Date: Tue, 20 Jul 2021 22:23:03 +0000
Message-ID: <130848.c883745589@nixpkgs.nixlore.dev>
In-Reply-To: <130848@nixpkgs.nixlore.dev>
References: <130848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130848#issuecomment-883745589
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've addressed the comments. It turns out that some Linux distributions that have this package in their repositories still use 1.14i for versioning even though they're not using an official release tarball. 

Perhaps it's still better not to deviate from our usual packaging practices. I've changed the version identifier to unstable.
