From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kanidm: init at 1.1.0-alpha.8, add module
Date: Mon, 02 May 2022 16:38:38 +0000
Message-ID: <143134.c1115105453@nixpkgs.nixlore.dev>
In-Reply-To: <143134@nixpkgs.nixlore.dev>
References: <143134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143134#issuecomment-1115105453
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I definetly want to include that in the test, but retrieving the password from the output might get cumbersome.

```
# kanidmd recover_account -c /nix/store/nbcbk7a82yb6mn9jl7iwq6ziqh09rrrs-server.toml -n admin |& grep "password reset to" | awk '{ print $NF }'
1uffaUP9cQUKFgEpcZfqAr83EpyD7JsMvHMD0zGu6s3vhXc6
```

The actual question would be how to get the config path.

> What do you think, y'all? If anybody is willing to merge this, I'll squash the PR into two commits (one for package, one for the module).

I think we're pretty close, I'll have a look over everything tonight.
