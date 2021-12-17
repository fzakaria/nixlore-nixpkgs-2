From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Fri, 17 Dec 2021 08:59:44 +0000
Message-ID: <142282.rc771213158@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.7e0abb67d512@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.7e0abb67d512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r771213158
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-handling-dependencies.section.md b/nixos/doc/manual/development/systemd-handling-dependencies.section.md
> @@ -0,0 +1,26 @@
> [...]
> +
> +After:
> +- use `after = [ "B" ];`, if service A needs B to active before it is started. Note that with this setting, if you shutdown B, A will be shut down first.
> +
> +PartOf:
> +- use `partOf = [ "B" ];`, if service A needs to re-started when service B is.
> +
> +Note that `wants,requires,bindsTo` are orthogonal to `after`. The most common occurence in nixpkgs is `requires` and `after`.

"and" makes it sound (to me) like the 2 most common occurrences are being listed 

```suggestion
Note that `wants,requires,bindsTo` are orthogonal to `after`. The most common occurrence in nixpkgs is `requires` with `after`.
```
