From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] elk: 7.5.1 -> 7.11.1
Date: Tue, 31 Aug 2021 02:35:53 +0000
Message-ID: <114456.c908849021@nixpkgs.nixlore.dev>
In-Reply-To: <114456@nixpkgs.nixlore.dev>
References: <114456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114456#issuecomment-908849021
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only seeing this PR now.
I've made the upgrade to elk 7.10.2 which is the last version including oss.
Most of the fixes in this PR are integrated, except the hashes for version 7.11.1 of course.
There is one more weird fix needed to get elasticsearch working properly, the jvm gc.log option needs to be a writeable path.
I've got the fix in this PR https://github.com/NixOS/nixpkgs/pull/136255
There are 2 things that I'm not sure about. If anybody is interested, it could use some feedback.
