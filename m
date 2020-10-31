From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sat, 31 Oct 2020 23:43:41 +0000
Message-ID: <102265.rc515553908@nixpkgs.nixlore.dev>
In-Reply-To: <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515553908
X-GitHub-Login: jtojnar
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

Missing `platforms`.
