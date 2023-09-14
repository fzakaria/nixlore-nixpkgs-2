From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Thu, 14 Sep 2023 12:49:51 +0000
Message-ID: <254741.rc1325901320@nixpkgs.nixlore.dev>
In-Reply-To: <254741.rc1324199048@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.rc1324199048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1325901320
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/platform-support.appendix.md b/doc/platform-support.appendix.md
> @@ -0,0 +1,11 @@
> +# Platform Support {#appendix-platform-support}
> +
> +Currently, the `x86_64-linux` platform receives the highest level of support, both in terms of CI and of developer attention.
> +The `aarch64-linux` plaform is also well supported, with most packages building succesfully in CI.
> +
> +On Darwin, `aarch64-darwin` receives better support than `x86_64-darwin`.

I can't really disagree with the statement. Most of NixOS/darwin-maintainers seem to be aarch64-darwin users. The Darwin builders for Hydra are aarch64-darwin for the most part, emulating x86_64-darwin when necessary. Maybe a qualifier like "slightly" is appropriate. The goal is for them to be equal for the foreseeable future.
