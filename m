From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cryptpad version 4.7.0 is out, but nixpkgs' is at 3.20.1
Date: Thu, 12 Aug 2021 18:14:29 +0000
Message-ID: <128154.c897862585@nixpkgs.nixlore.dev>
In-Reply-To: <128154@nixpkgs.nixlore.dev>
References: <128154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128154#issuecomment-897862585
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau I am confused :confused:

Just enabling `services.cryptpad.enable = true` never worked for me out of the box (on my server - having cryptpad only locally doesn't fit my needs)...
("worked out" mean: although the websites loaded fine, its features are unusable because of a warning telling it's misconfigured)

At the time, I saw:
* https://discourse.nixos.org/t/cryptpad-is-this-a-bug-or-must-i-configure-something/
* https://github.com/NixOS/nixpkgs/pull/89384#issuecomment-784822302

that pointed towards quite a complicated `nginx` config (a nixification of [what they show in their documentation](https://github.com/xwiki-labs/cryptpad/blob/cb0c4363e0d22265835684ab38ba66f61190be5e/docs/example.nginx.conf))...
