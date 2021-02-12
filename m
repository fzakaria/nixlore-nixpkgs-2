From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: 1.49.0 -> 1.50.0
Date: Fri, 12 Feb 2021 22:24:14 +0000
Message-ID: <112792.c778487596@nixpkgs.nixlore.dev>
In-Reply-To: <112792@nixpkgs.nixlore.dev>
References: <112792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112792#issuecomment-778487596
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Firefox no longer builds on this branch:
> 
> 
> 
> ```
> 
> error: failed to parse manifest at `/build/firefox-85.0.1/Cargo.toml`
> 
> 
> 
> Caused by:
> 
>   dependency (nix) specification is ambiguous. Only one of `branch`, `tag` or `rev` is allowed.
> 
> ```
> 
> 

Sounds like that's a breaking change from cargo 1.50.0. what should we do about it? Wait for a new Firefox, or patch the Firefox cargo toml/lock
