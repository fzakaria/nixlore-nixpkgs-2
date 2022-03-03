From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 03 Mar 2022 16:10:53 +0000
Message-ID: <157056.c1058210722@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1058210722
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly is the problem with putting one's own functions in `my-lib` or whatever, instead of globally injecting it into `lib`?

There rarely is, unless you're polyfilling missing functionality in the stable release for example. Like the "incompatibilities" link in my previous comment.
