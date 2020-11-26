From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 10:11:40 +0000
Message-ID: <105007.rc530916162@nixpkgs.nixlore.dev>
In-Reply-To: <105007.patch.2bb9e7c18a6b@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev> <105007.patch.2bb9e7c18a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#discussion_r530916162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
> @@ -0,0 +1,116 @@
> +# BEAM Languages (Erlang, Elixir & LFE)
> +
> +## Introduction
> +
> +In this document and related Nix expressions, we use the term, *BEAM*,

It would be nice not to hard-wrap the lines. All modern editors (even stuff like nano) have soft-wrapping, while tools like `git diff` cannot handle hard-diffing.
