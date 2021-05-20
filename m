From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sage: update tests to adapt to matplotlib and sphinx upgrades
Date: Thu, 20 May 2021 01:37:24 +0000
Message-ID: <123698.c844614805@nixpkgs.nixlore.dev>
In-Reply-To: <123698@nixpkgs.nixlore.dev>
References: <123698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123698#issuecomment-844614805
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sageWithDoc` times out because it doesn't run in parallel. Also, there's a weird "permission denied" error on ofBorg x86-64_linux when copying a CSS file that's probably related to matplotlib but it doesn't seem fatal.
