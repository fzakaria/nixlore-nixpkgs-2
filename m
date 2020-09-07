From: "stravid" <stravid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailcatcher Ruby gem with native extension broken on macOS
Date: Mon, 07 Sep 2020 06:13:14 +0000
Message-ID: <96908.c688060418@nixpkgs.nixlore.dev>
In-Reply-To: <96908@nixpkgs.nixlore.dev>
References: <96908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96908#issuecomment-688060418
X-GitHub-Login: stravid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl why can I install mailcatcher without nix-shell just fine if it's broken upstream?

I specifically installed the `eventmachine` gem and the native extension built just fine with Ruby 2.6.6.

~~~
$ ruby --version
ruby 2.6.6p146 (2020-03-31 revision 67876) [x86_64-darwin17]

$ gem install eventmachine -v 1.0.9.1
Building native extensions. This could take a while...
Successfully installed eventmachine-1.0.9.1
1 gem installed
~~~
