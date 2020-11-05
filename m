From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emv: init at 1.0.11
Date: Thu, 05 Nov 2020 02:45:49 +0000
Message-ID: <102846.c722101637@nixpkgs.nixlore.dev>
In-Reply-To: <102846@nixpkgs.nixlore.dev>
References: <102846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102846#issuecomment-722101637
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 102846` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:
> 2 packages built:
> ```
> ERROR: Package 'emv' requires a different Python: 2.7.18 not in '>=3.4'
> ```

Should be fixed; rerunning nixpkgs-review locally now. Renamed the attr to just "emv", since that's what it's called on pypi.
