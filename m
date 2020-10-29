From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OSCAR: init at 1.2.0
Date: Thu, 29 Oct 2020 14:36:10 +0000
Message-ID: <101945.c718795171@nixpkgs.nixlore.dev>
In-Reply-To: <101945@nixpkgs.nixlore.dev>
References: <101945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101945#issuecomment-718795171
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review pr 101945 works for me:

```
$ nix-store -q --deriver /nix/store/6dn4vrwazddcd12894a8fnv256wyg3h1-OSCAR-1.2.0/bin/OSCAR
/nix/store/20ggyh6f5nm6c28cv5rjafvcknnk3d9w-OSCAR-1.2.0.drv
```

(note I have the same /nix/store output hash that you have.)
