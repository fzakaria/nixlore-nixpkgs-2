From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 04 May 2022 10:15:40 +0000
Message-ID: <171418.c1117146145@nixpkgs.nixlore.dev>
In-Reply-To: <171418@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#issuecomment-1117146145
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 llvm 14 is not yet working fully, so this actually uses 13 by default. I forward-ported the changes to 14 so they won't get lost as llvm gets upgraded
