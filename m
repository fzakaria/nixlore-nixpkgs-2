From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: remove autogen from build dependencies
Date: Fri, 22 Jan 2021 18:46:01 +0000
Message-ID: <110056.c765613783@nixpkgs.nixlore.dev>
In-Reply-To: <110056@nixpkgs.nixlore.dev>
References: <110056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110056#issuecomment-765613783
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, which -darwin have you tested? Both?

I tested on aarch64-darwin (#105026), the only thing I have. 

> and I assume you kept default withSecurity = false

I haven't changed any defaults other than adding `aarch64-darwin` to `extra-platforms`.
