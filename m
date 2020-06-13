From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: Add description attribute from GitHub metadata.
Date: Sat, 13 Jun 2020 21:49:14 +0000
Message-ID: <90257.c643682639@nixpkgs.nixlore.dev>
In-Reply-To: <90257@nixpkgs.nixlore.dev>
References: <90257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90257#issuecomment-643682639
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not entirely sure why, but the description  line is missing a space:
```
meta.description ="Vim configuration for Zig";
```
should be 
```
meta.description = "Vim configuration for Zig";
```
