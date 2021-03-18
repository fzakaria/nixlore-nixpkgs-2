From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Dlang update
Date: Thu, 18 Mar 2021 15:35:21 +0000
Message-ID: <115265.rc596985766@nixpkgs.nixlore.dev>
In-Reply-To: <115265.patch.b383740981aa@nixpkgs.nixlore.dev>
References: <115265@nixpkgs.nixlore.dev> <115265.patch.b383740981aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115265#discussion_r596985766
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/onedrive/default.nix b/pkgs/applications/networking/sync/onedrive/default.nix
> @@ -4,13 +4,13 @@
> [...]
> +  version = "2.4.10";
>  
>    src = fetchFromGitHub {
>      owner = "abraunegg";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "12g2z6c4f65y8cc7vyhk9nlg1mpbsmlsj7ghlny452qhr13m7qpn";
> +    sha256 = "sha256:0dvxjkni66g82j9wr6yy07sn7d7yr7bbc0py89pxybvsbid88l65";

Remove the `sha256:` prefix, it's not necessary, undocumented and will likely get removed in the future (Also in the other places it appears).
