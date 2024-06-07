From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Fri, 07 Jun 2024 11:03:04 +0000
Message-ID: <245511.c2154606357@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#issuecomment-2154606357
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why introduce a new package rather than just adding these tools to `ubootTools`?

Those have different use cases. `ubootTools` is for building and managing images. You want to have them on the platform where you build images. `ubootEnvTools` are tools for managing boot environments, and thus, you want to have them inside those built images.
