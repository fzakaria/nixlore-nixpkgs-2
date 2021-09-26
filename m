From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Sun, 26 Sep 2021 11:22:44 +0000
Message-ID: <134618.r763685694@nixpkgs.nixlore.dev>
In-Reply-To: <134618@nixpkgs.nixlore.dev>
References: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618#pullrequestreview-763685694
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I'm more familiar with the inverted syntax...

That's fine, too.

> Not sure what is gained by not putting awk in the path

It's a principle of Nix to reduce global state to a minimum. Putting `awk` in PATH implies that the service itself might require `awk` to operate when it's in fact used only at a single place in `script`.

>  I prefer the current style, ...

`<bikeshedding>`
But in **all** other places where you've introduced multiline strings you're using the formatting style that I suggested. 😉
`</bikeshedding>`
