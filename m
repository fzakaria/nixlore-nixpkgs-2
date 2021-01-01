From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenukum: init at 0.3.5
Date: Fri, 01 Jan 2021 00:53:13 +0000
Message-ID: <106674.c753234361@nixpkgs.nixlore.dev>
In-Reply-To: <106674@nixpkgs.nixlore.dev>
References: <106674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106674#issuecomment-753234361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106674` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- freenukum
```
error[E0425]: cannot find value `font_path` in this scope
  --> src/graphics.rs:20:20
   |
20 |         .load_font(font_path, 10)
   |                    ^^^^^^^^^ not found in this scope

error: aborting due to previous error

For more information about this error, try `rustc --explain E0425`.
error: could not compile `freenukum`

To learn more, run the command again with --verbose.
warning: build failed, waiting for other jobs to finish...
error: build failed
```
Please mark it broken on darwin.
