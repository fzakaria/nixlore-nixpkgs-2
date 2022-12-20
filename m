From: "sephalon" <sephalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicost: init at 1.1.15
Date: Tue, 20 Dec 2022 18:51:03 +0000
Message-ID: <165666.rc1053644776@nixpkgs.nixlore.dev>
In-Reply-To: <165666.rc846830083@nixpkgs.nixlore.dev>
References: <165666@nixpkgs.nixlore.dev> <165666.rc846830083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165666#discussion_r1053644776
X-GitHub-Login: sephalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicost/default.nix b/pkgs/applications/science/electronics/kicost/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    XlsxWriter
> +    tqdm
> +    requests
> +    validators
> +    wxPython_4_1
> +    colorama
> +  ];
> +

@SuperSandro2000 Sorry, got distracted with other projects… I have updated to the latest release 1.1.15. Tests cannot be run though because test (artifacts) are missing in the Python source distribution (both with KiCost and the new dependency kicost-digikey-api-v3). I will get in touch with the maintainers to get this fixed in future releases.
