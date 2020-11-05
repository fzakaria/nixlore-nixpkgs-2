From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] openjdk: 11.0.8 -> 11.0.9
Date: Thu, 05 Nov 2020 18:31:39 +0000
Message-ID: <102831.c722560161@nixpkgs.nixlore.dev>
In-Reply-To: <102831@nixpkgs.nixlore.dev>
References: <102831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102831#issuecomment-722560161
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since this is a point release of JDK, I wouldn't expect any breaking changes

That's reasonable, but it can't hurt to double check. openjdk is a very central package, and not all projects assign the same meaning to "point release".

Thanks for checking! I think the issue you linked is fine, since its a very minor regression and security-relevant.
