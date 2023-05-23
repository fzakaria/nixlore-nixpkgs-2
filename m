From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuxedo-rs: init at 0.2.2
Date: Tue, 23 May 2023 07:32:22 +0000
Message-ID: <231384.c1558697334@nixpkgs.nixlore.dev>
In-Reply-To: <231384@nixpkgs.nixlore.dev>
References: <231384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231384#issuecomment-1558697334
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't seem to like
> 
> ```nix
> inherit ((lib.importTOML "${src}/tailord/Cargo.toml").package) version;
> ```

Yes, in the output of nixpkgs-review it looks like it doesn't like that part.
