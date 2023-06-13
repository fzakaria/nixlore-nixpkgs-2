From: "Animeshz" <Animeshz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerApp is unable to install/build gem from a git source
Date: Tue, 13 Jun 2023 05:59:56 +0000
Message-ID: <128223.c1588595898@nixpkgs.nixlore.dev>
In-Reply-To: <128223@nixpkgs.nixlore.dev>
References: <128223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128223#issuecomment-1588595898
X-GitHub-Login: Animeshz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having issue as well, is there any temporal fix atleast? Its annoying, and making my setup not-so-reproducible, I'm bundling puppet and it says:

```bash
find: '/nix/store/wq6bbkdak5ir3ycv6d2dfjhp3csl3c9r-puppet-7.26.0/lib/ruby/gems/3.1.0/gems/puppet-7.26.0': No such file or directory
```

Its actually been created with rev: at `/nix/store/21n7lgbhyahwg4agxgwnf0h9i4b4xvxl-ruby3.1.4-puppet-7.26.0/lib/ruby/gems/puppet-5e6faed3498a` and haven't been copied over.
