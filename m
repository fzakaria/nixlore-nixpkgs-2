From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unbound: Impossible to specify multiple "include" directives.
Date: Thu, 06 May 2021 10:16:50 +0000
Message-ID: <121878.c833410129@nixpkgs.nixlore.dev>
In-Reply-To: <121878@nixpkgs.nixlore.dev>
References: <121878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121878#issuecomment-833410129
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide me with the value you set the option to?

An example has been provided above. Simply set `services.unbound.settings.include` to a list of string. The service will fail, but it should work. You can try `services.unbound.settings.include = [ "/path/to/file/a" "/path/to/file/b" ]`
