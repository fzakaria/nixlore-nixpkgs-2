From: "stevecheckoway" <stevecheckoway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby's mkmf produces Makefiles with incorrect paths
Date: Tue, 31 Jan 2023 19:32:08 +0000
Message-ID: <177130.c1410951722@nixpkgs.nixlore.dev>
In-Reply-To: <177130@nixpkgs.nixlore.dev>
References: <177130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177130#issuecomment-1410951722
X-GitHub-Login: stevecheckoway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@donferi My experience as a maintainer of a gem that has a native extension is that the extra linker flags cause warnings like
```
ld: warning: directory not found for option '-L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ruby-2.7.6/lib'
```
but that the build succeeds despite the warning. Which gems are failing for you?
