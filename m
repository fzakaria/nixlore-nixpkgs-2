From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.19.6 -> 3.0.0
Date: Thu, 11 May 2023 16:27:32 +0000
Message-ID: <231083.c1544304134@nixpkgs.nixlore.dev>
In-Reply-To: <231083@nixpkgs.nixlore.dev>
References: <231083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231083#issuecomment-1544304134
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this fit with #229770? If this was merged later, you could just update buildDartApplication.

`buildDartApplication` will need to be updated to use the `doPubGet` function.
