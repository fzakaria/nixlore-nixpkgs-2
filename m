From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-client: init at 0.10.0
Date: Mon, 25 Oct 2021 16:20:47 +0000
Message-ID: <142866.rc735762400@nixpkgs.nixlore.dev>
In-Reply-To: <142866.r788346357@nixpkgs.nixlore.dev>
References: <142866@nixpkgs.nixlore.dev> <142866.r788346357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142866#discussion_r735762400
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/graphql-client/add-Cargo.lock.patch b/pkgs/development/tools/graphql-client/add-Cargo.lock.patch
> @@ -0,0 +1,1588 @@
> +diff --git a/Cargo.lock b/Cargo.lock

the crates.io version has a [Cargo.lock](https://docs.rs/crate/graphql_client_cli/0.10.0/source/Cargo.lock), you can use `fetchCrate` to avoid this patch
