From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Fri, 02 Oct 2020 19:39:27 +0000
Message-ID: <94011.c702922092@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-702922092
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc do you think setting `kernel.sysctl."kernel.hostname"`, or setting a transient hostname via `hostnamectl` would be suffient to work this around?

I'd assume this mostly breaks "enterprise tooling" outside the NixOS ecosystem reading the hostname directly, not from the module system.
