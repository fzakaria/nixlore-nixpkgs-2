From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Wed, 02 Sep 2020 19:17:31 +0000
Message-ID: <96708.c685944121@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-685944121
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restart required is a crash message that occurs when a process doesn't send a notification about build IDs matching (which likely occurs after opening X display). This can be seen in Firefox's source code.
