From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sun, 01 Nov 2020 01:24:55 +0000
Message-ID: <102265.rc515561701@nixpkgs.nixlore.dev>
In-Reply-To: <102265.rc515553908@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.rc515553908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515561701
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    install -Dm755 TimeKeeper/TimeKeeper $out/bin/timekeeper
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Log hours worked and make reports";
> +    homepage = "https://github.com/bburdette/TimeKeeper";
> +    maintainers = with maintainers; [ bburdette ];
> +    license = licenses.bsd3;

Just added x86_64-linux, haven't tested anything else.
