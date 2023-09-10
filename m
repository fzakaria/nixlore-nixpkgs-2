From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rimgo: init at 1.2.0 & module
Date: Sun, 10 Sep 2023 19:41:09 +0000
Message-ID: <253548.rc1320850817@nixpkgs.nixlore.dev>
In-Reply-To: <253548.rc1320757371@nixpkgs.nixlore.dev>
References: <253548@nixpkgs.nixlore.dev> <253548.rc1320757371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253548#discussion_r1320850817
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rimgo/package.nix b/pkgs/by-name/ri/rimgo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +  vendorHash = "sha256-u5N7aI9RIQ3EmiyHv0qhMcKkvmpp+5G7xbzdQcbhybs=";
> +  meta = with lib; {
> +    description = "An alternative frontend for Imgur";
> +    platforms = platforms.unix;
> +    homepage = "https://codeberg.org/rimgo/rimgo";
> +    license = with licenses; [agpl3Only];
> +    maintainers = with maintainers; [quantenzitrone];

about the `[quantenzitrone]` -> `[ quantenzitrone ]` part:
i format with alejandra until RFC 101 gets merged (or at least until the developed tooling is ready), which will also reformat all of nixpkgs to the specified style
until then, any bikeshedding about meaningless style attributes in PRs is useless
