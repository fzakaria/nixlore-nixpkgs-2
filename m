From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Thu, 07 Jul 2022 17:33:35 +0000
Message-ID: <176661.c1177976112@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1177976112
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this: https://github.com/golang/go/issues/51091.

I assume that means it’s not a problem with my `callPackage` change but rather with the version of the dependency used by the package.
