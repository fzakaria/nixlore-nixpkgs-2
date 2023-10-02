From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Mon, 02 Oct 2023 14:31:36 +0000
Message-ID: <254741.rc1342772177@nixpkgs.nixlore.dev>
In-Reply-To: <254741.patch.b19e9bebdc8e@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.patch.b19e9bebdc8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1342772177
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/platform-support.chapter.md b/doc/using/platform-support.chapter.md
> @@ -0,0 +1,16 @@
> [...]
> +- `aarch64-linux`: Well supported, with most packages building successfully in CI.
> +- `aarch64-darwin`: Receives better support than `x86_64-darwin`.
> +- `x86_64-darwin`: Receives some support.
> +
> +Many other platforms are supported, with varying levels of support.
> +
> +A more formal definition of different platform support tiers was accepted with [RFC046], but is not fully implemented so far.
> +The preliminary platform list in the RFC's [Appendix A] can be used as guidance, but is not up to date.

```suggestion
The preliminary platform list in the RFC's [Appendix A] is not up to date, but can be used as guidance.
```
