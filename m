From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vend: Use nix-community fork of vend.
Date: Tue, 04 Aug 2020 07:00:33 +0000
Message-ID: <94574.c668418251@nixpkgs.nixlore.dev>
In-Reply-To: <94574@nixpkgs.nixlore.dev>
References: <94574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94574#issuecomment-668418251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the issue with [nomad-software/vend](https://github.com/nomad-software/vend), are they not accepting patches?
> 
> Unless the project is a complete rewrite, I would keep the same name. It's not great, live with it :-D
> 
> If we have to fork it, I would also make sure that the repo is recorded as a fork of upstream for clarity's sake, and add an explanation to the README to explain why we need a long-term fork.

The main motivation is to prevent checksum breaks. Upstream does not care about this too much and automatic updates by r-ryantm might introduce silent checksum changes. The tool itself is not overly complex that's why I think maintaining it our self is the better way to not break things in `buildGoModule`.
