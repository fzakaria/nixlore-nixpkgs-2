From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Mon, 10 Aug 2020 00:26:33 +0000
Message-ID: <94983.c671120459@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-671120459
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should just encourage people to use `mkEnableOption name // { default = true; }` instead of manually writing down the option? Actually find that quite readable and concise – i.e. do we really have to encode this in a new function?

@xaverdh That's a possibility, though it does not set `example` to `false` which would make more sense, and is less clear when the `name` description spans over several lines.
