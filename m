From: "Magellol" <Magellol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shell_gpt: 0.7.3 -> 0.8.8
Date: Wed, 12 Apr 2023 15:42:00 +0000
Message-ID: <225840.c1505499094@nixpkgs.nixlore.dev>
In-Reply-To: <225840@nixpkgs.nixlore.dev>
References: <225840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225840#issuecomment-1505499094
X-GitHub-Login: Magellol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MGlolenstine I was adding the `.` to target the current directory. I thought to test I had to point to the local folder for `shell_gpt`. That's what they say in the docs
```
nix-build -A pkg-attribute-name <path to your local nixpkgs folder> 
```
If I run `nix-build -A shell_gpt` it builds the `0.7.3` version 🤔
```
result -> /nix/store/yv6hvy5hid6vh9fychl12y5pzp4ch9y1-shell_gpt-0.7.3
```
