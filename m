From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] programs.ssh.knownHosts.<name>.hostNames -> extraHostNames
Date: Mon, 21 Mar 2022 18:17:28 +0000
Message-ID: <155517.c1074252733@nixpkgs.nixlore.dev>
In-Reply-To: <155517@nixpkgs.nixlore.dev>
References: <155517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155517#issuecomment-1074252733
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ohh I understand. Thanks for the example. Yeah, seems to me like a good solution is making `publicKey` into a list `publicKeys`, no? Writing out a single host in multiple entries like this seems like a pain, and there is naturally a list of public keys associated with a host, not a single public key.

Is it designed the way it is so that each entry corresponds to a line in the `known_hosts` file?
