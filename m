From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.2.16 -> 6.2.22
Date: Sun, 11 Sep 2022 02:09:33 +0000
Message-ID: <190704.c1242847590@nixpkgs.nixlore.dev>
In-Reply-To: <190704@nixpkgs.nixlore.dev>
References: <190704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190704#issuecomment-1242847590
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both ofborg and me locally are failing on the sqlite3 gem:
```
/nix/store/jm84vm3bmb81kyq435iiqcm3zid9h9vp-ruby-2.7.6/lib/ruby/2.7.0/rubygems/core_ext/kernel_require.rb:85:in `require': cannot load such file -- mini_portile2 (LoadError)
        from /nix/store/jm84vm3bmb81kyq435iiqcm3zid9h9vp-ruby-2.7.6/lib/ruby/2.7.0/rubygems/core_ext/kernel_require.rb:85:in `require'
        from extconf.rb:2:in `<main>'
```
Probably not a metasploit issue itself, but stops me from testing. Checking it now...
