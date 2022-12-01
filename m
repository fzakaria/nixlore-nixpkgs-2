From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-ssh: allow empty hostKeys
Date: Thu, 01 Dec 2022 13:57:50 +0000
Message-ID: <197382.r1201035292@nixpkgs.nixlore.dev>
In-Reply-To: <197382@nixpkgs.nixlore.dev>
References: <197382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197382#pullrequestreview-1201035292
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would in favor of:

- an option `ignoreEmptyHostKeys`
- keep the assert and use that flag to override it
- no warning if `ignoreEmptyHostKeys` is explicitly set

But I have no strong opinion on this.
