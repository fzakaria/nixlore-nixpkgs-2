From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: remove build references from cross compiles
Date: Mon, 09 May 2022 19:59:33 +0000
Message-ID: <138580.c1121518078@nixpkgs.nixlore.dev>
In-Reply-To: <138580@nixpkgs.nixlore.dev>
References: <138580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138580#issuecomment-1121518078
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested build of wmctrl which has glib.dev in its nativeBuildInputs. Also tested building json-glib. LGTM.

These tools should be executed from the `build` package rather than the `host` package anyway. Let's see how this goes.
