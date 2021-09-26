From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: metasploit no longer builds on unstable
Date: Sun, 26 Sep 2021 13:50:32 +0000
Message-ID: <137125.c927309864@nixpkgs.nixlore.dev>
In-Reply-To: <137125@nixpkgs.nixlore.dev>
References: <137125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137125#issuecomment-927309864
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm I am hitting this bug.
```
/nix/store/yfmnyvd0asw5bs24lg611xn2gi4prqla-ruby-2.7.4/lib/ruby/2.7.0/rubygems/dependency.rb:311:in `to_specs': Could not find 'mini_portile2' (~> 2.6.1) among 49 total gem(s) (Gem::Mis>
Checked in 'GEM_PATH=/nix/store/yfmnyvd0asw5bs24lg611xn2gi4prqla-ruby-2.7.4/lib/ruby/gems/2.7.0:/nix/store/zp9qv1i9d21xdbmaypk03rp2iwfc8x0v-ruby2.7.4-nokogiri-1.12.2/lib/ruby/gems/2.7.0>
        from /nix/store/yfmnyvd0asw5bs24lg611xn2gi4prqla-ruby-2.7.4/lib/ruby/2.7.0/rubygems/dependency.rb:323:in `to_spec'
        from /nix/store/yfmnyvd0asw5bs24lg611xn2gi4prqla-ruby-2.7.4/lib/ruby/2.7.0/rubygems/core_ext/kernel_gem.rb:62:in `gem'
        from extconf.rb:407:in `process_recipe'
        from extconf.rb:896:in `<main>'

 ```
