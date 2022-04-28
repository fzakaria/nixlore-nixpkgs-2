From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 16:41:22 +0000
Message-ID: <170346.c1112428914@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#issuecomment-1112428914
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These files are getting increasingly less common. A generic way to fix this would be to patch the metadata file inside the wheel post build and pre install. Open wheel, modify file, write again.

This is one approach that I didn't thought before. I will study it some more to see how easy would be to do this.

Would really appreciate if you have some pointers to help.
