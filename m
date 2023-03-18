From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nokogiri build failure when building ruby+rails environment
Date: Sat, 18 Mar 2023 07:20:01 +0000
Message-ID: <190084.c1474757978@nixpkgs.nixlore.dev>
In-Reply-To: <190084@nixpkgs.nixlore.dev>
References: <190084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190084#issuecomment-1474757978
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DrPyser  the issue you are experiencing is related to bundix not supporting platform specific gem

you can read more in nixpkgs manual https://nixos.org/manual/nixpkgs/stable/#developing-with-ruby

search for section 17.30.2.3. Platform-specific gems

You basically need to remove all platform specific gems from your Gemfile.lock ( i did manually )


as for @n8henrie not sure if you have same issue, please provide full build log

@raboof I think your issue is not related, can you provide steps to reproduce ? ( maybe in different issue )
