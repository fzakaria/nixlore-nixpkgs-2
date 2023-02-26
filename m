From: "haodeon" <haodeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh: When installed via nix-env on linux server, client returns "The locale requested by LANG=en_US.UTF-8 isn't available here"
Date: Sun, 26 Feb 2023 06:56:54 +0000
Message-ID: <90523.c1445282673@nixpkgs.nixlore.dev>
In-Reply-To: <90523@nixpkgs.nixlore.dev>
References: <90523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90523#issuecomment-1445282673
X-GitHub-Login: haodeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else experiencing this issue I couldn't get it to work by just exporting LOCALE_ARCHIVE in `.profile`.

I had to wrap mosh-server like the patch above except LOCAL_ARCHIVE points to the system locale.
