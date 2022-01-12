From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mautrix python module incorrectly advertises python 3.7 support
Date: Wed, 12 Jan 2022 20:21:32 +0000
Message-ID: <154437.c1011419161@nixpkgs.nixlore.dev>
In-Reply-To: <154437@nixpkgs.nixlore.dev>
References: <154437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154437#issuecomment-1011419161
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue template has this section, do you mind running the commands from it?:

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```


The exposed `pkgs.mautrix-*`  are using pyton3.9 on both unstable and 21.11.

Most likely, you're using an EOL release.
