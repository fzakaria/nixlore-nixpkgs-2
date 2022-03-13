From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Sun, 13 Mar 2022 22:56:27 +0000
Message-ID: <162436.rc825516414@nixpkgs.nixlore.dev>
In-Reply-To: <162436.rc825436499@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.rc825436499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r825516414
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/upstream-info.json b/pkgs/applications/networking/browsers/chromium/upstream-info.json
> @@ -1,5 +1,7 @@
>  {
>    "stable": {
> +    "version_darwin": "99.0.4844.51",
> +    "sha256_darwin": "14v5r6qn34k7jw2qilay4b3495gcjq701714732q23zn17jfynv6",

Regarding the structure/file, sure, I can change that. Are you suggesting to have a separate update script too?

For the updates, yes I am willing to if I have a way of automating it. It seems like it should be possible to do with GitHub actions. Isn't this a general problem? I'm surprised nixpkgs doesn't have a solution to this already.
