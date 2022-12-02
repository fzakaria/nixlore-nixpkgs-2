From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 7.5 -> 7.6, 6.9.2 -> 6.9.3
Date: Fri, 02 Dec 2022 07:04:50 +0000
Message-ID: <202868.c1334838899@nixpkgs.nixlore.dev>
In-Reply-To: <202868@nixpkgs.nixlore.dev>
References: <202868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202868#issuecomment-1334838899
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the backport label as OpenJDK18 has been removed due to EOL and Gradle 7.5 lacks support for OpenJDK 19.

@mweinelt Maybe add "check Gradle supports latest OpenJDK" to the release checklist, right after "remove EOL Java versions".
