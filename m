From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rt: 4.4.4 -> 5.0.1
Date: Tue, 27 Apr 2021 20:17:29 +0000
Message-ID: <120926.c827901526@nixpkgs.nixlore.dev>
In-Reply-To: <120926@nixpkgs.nixlore.dev>
References: <120926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120926#issuecomment-827901526
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are probably not found in other distributions since I created some of them ;) Apart from the users-groups patch (which is needed to get it to "build" in the sandbox) the rest is to prevent RT from leaking its version all over the internet. May be a good choice so people don't find vulns for that specific version too easily
