From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-logout: init at 1.4
Date: Tue, 05 Sep 2023 18:07:00 +0000
Message-ID: <253437.c1707074733@nixpkgs.nixlore.dev>
In-Reply-To: <253437@nixpkgs.nixlore.dev>
References: <253437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253437#issuecomment-1707074733
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another thing: why remove the trailing comma for ninja?

now ninja always has to be the last argument, because any argument added after ninja would need to change 2 lines
```diff
- ninja
+ ninja,
+ anotherdependency
```
as far as i know, nix has no problem with trailing commas in function arguments, 
so even if you remove the `...`, the trailing comma could've stayed
