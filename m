From: "thlr1" <thlr1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Mon, 13 Mar 2023 09:40:34 +0000
Message-ID: <218575.c1465807508@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465807508
X-GitHub-Login: thlr1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy , @DianaOlympos , this is *exactly* what I wrote on the issue.

The build works when *explicitely* injecting `openssl_1_1` instead of `openssl` in the build. All is fine, I can build Erlang and use it.

However as an end user I should not have to do this. I will not look for the exact commit of nixpkgs where `ErlangR24` builds fine. I will also not use Erlang 25 or even the latest Erlang 24, as this choice is not mine to make. I realize I wasn't very clear on these subjects, for that I apologize.

Sorry if I look annoyed, I am grateful for your help.

Now, maybe I did not understand something here. Isn't `ErlangR24` an alias to a correct build of Erlang 24? What happens if I use `ErlangR24` and override its version? How do you build Erlang in the first place, if the version of `openssl` you are using in the definition is not right?
