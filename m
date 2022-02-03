From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invidious: startup fails with local database due to auth failures
Date: Thu, 03 Feb 2022 04:07:28 +0000
Message-ID: <157361.c1028582847@nixpkgs.nixlore.dev>
In-Reply-To: <157361@nixpkgs.nixlore.dev>
References: <157361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157361#issuecomment-1028582847
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner you're right.  I manually started `nscd.service` and everything works with the stable version of this package.

Welp.
