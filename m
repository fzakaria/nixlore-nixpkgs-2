From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Nikola: fix tests
Date: Sun, 16 Aug 2020 04:16:56 +0000
Message-ID: <95549.rc471062910@nixpkgs.nixlore.dev>
In-Reply-To: <95549.rc471062288@nixpkgs.nixlore.dev>
References: <95549@nixpkgs.nixlore.dev> <95549.rc471062288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95549#discussion_r471062910
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Nikola/fix_markdown_test.patch b/pkgs/development/python-modules/Nikola/fix_markdown_test.patch
> @@ -0,0 +1,25 @@
> [...]
> +@@ -31,8 +31,8 @@
> + <table class="codehilitetable"><tr><td class="linenos">\
> + <pre>1</pre>\
> + </td><td class="code"><pre class="code literal-block">\
> +-from this
> +-</pre>
> ++`from this
> ++`</pre>

It's already fixed in upstream (from version 8.1.0 onwards). So an option to prevent including this would be to upgrade to the latest version.
