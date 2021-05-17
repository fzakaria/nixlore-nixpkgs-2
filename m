From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: add readline support, slight refactor
Date: Mon, 17 May 2021 01:12:43 +0000
Message-ID: <123307.c841914292@nixpkgs.nixlore.dev>
In-Reply-To: <123307@nixpkgs.nixlore.dev>
References: <123307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123307#issuecomment-841914292
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to "hide" this behind a flag. `bash` will pull in `readline` anyway.
