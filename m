From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.11] ruby: 2.7.7 -> 2.7.8, 3.0.5 -> 3.0.6, 3.1.3 -> 3.1.4
Date: Sun, 09 Apr 2023 11:06:54 +0000
Message-ID: <224647.c1501102979@nixpkgs.nixlore.dev>
In-Reply-To: <224647@nixpkgs.nixlore.dev>
References: <224647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224647#issuecomment-1501102979
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ruby and ruby_3_0 seem to build now, but for ruby_3_1 I'm getting this build error:

```
...
shrinking /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/debug-1.6.3/debug/debug.so
shrinking /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/lib/ruby/gems/3.1.0/extensions/x86_64-linux/3.1.0/rbs-2.7.0/rbs_extension.so
shrinking /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/debug-1.6.3/lib/debug/debug.so
shrinking /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/lib/ruby/gems/3.1.0/gems/rbs-2.7.0/lib/rbs_extension.so
gzipping man pages under /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/share/man/
strip is /nix/store/9nj6qjqp0d25giirzj9f0k35g2s58g0h-gcc-wrapper-11.3.0/bin/strip
stripping (with command strip and flags -S) in  /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/lib /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/bin
patching script interpreter paths in /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4
checking for references to /build/ in /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4...
RPATH of binary /nix/store/n3v18kybab49hxfyz06y45gy0xirjhr8-ruby-3.1.4/lib/ruby/3.1.0/x86_64-linux/enc/trans/transdb.so contains a forbidden reference to /build/
```
