From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] electron: remove eol releases
Date: Fri, 18 Nov 2022 16:26:25 +0000
Message-ID: <201768.c1320248663@nixpkgs.nixlore.dev>
In-Reply-To: <201768@nixpkgs.nixlore.dev>
References: <201768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201768#issuecomment-1320248663
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're definitely insecure though. Most of these talk to the web and use known-insecure versions of electron.

They'll also still work, for the same definition of "working", by just using an old commit of nixpkgs.
