From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: package should not set permissions
Date: Thu, 11 Aug 2022 00:01:42 +0000
Message-ID: <147239.c1211421044@nixpkgs.nixlore.dev>
In-Reply-To: <147239@nixpkgs.nixlore.dev>
References: <147239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147239#issuecomment-1211421044
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wyndon Can you give more details? Why wouldn't it work?

In my experience, `system.activationScripts.*` doesn't do anything within a container. So basically, setting "downloadDirPermissions"  does nothing on my end.
