From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_3: init at 3.3.0.preview1
Date: Fri, 16 Jun 2023 07:17:58 +0000
Message-ID: <238057.rc1231878180@nixpkgs.nixlore.dev>
In-Reply-To: <238057.patch.f633f5965a6d@nixpkgs.nixlore.dev>
References: <238057@nixpkgs.nixlore.dev> <238057.patch.f633f5965a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238057#discussion_r1231878180
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -349,4 +349,11 @@ in {
>      sha256 = "sha256-lsV1WIcaZ0jeW8nydOk/S1qtBs2PN776Do2U57ikI7w=";
>      cargoSha256 = "sha256-6du7RJo0DH+eYMOoh3L31F3aqfR5+iG1iKauSV1uNcQ=";
>    };
> +
> +  ruby_3_3 = generic {
> +    version = rubyVersion "3" "3" "0" "preview1";
> +    sha256 = "sha256-w0VKkRd5uNdHqw6ocEEDDQAtUz7ayySF/lWLcITaJe0=";
> +    cargoSha256 = "sha256-6du7RJo0DH+eYMOoh3L31F3aqfR5+iG1iKauSV1uNcQ=";

cargo sha is indeed same as ruby 3_2
