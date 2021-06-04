From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.12.0 -> 2.0.0
Date: Fri, 04 Jun 2021 20:31:02 +0000
Message-ID: <125677.rc645833273@nixpkgs.nixlore.dev>
In-Reply-To: <125677.rc645641233@nixpkgs.nixlore.dev>
References: <125677@nixpkgs.nixlore.dev> <125677.rc645641233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125677#discussion_r645833273
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatbuffers/1.12.nix b/pkgs/development/libraries/flatbuffers/1.12.nix
> @@ -0,0 +1,24 @@
> [...]
> +      # Fixed a compilation error with GCC 10.0 to 11.0. July 6, 2020.
> +      # Should be included in the next release after 1.12.0
> +      url = "https://github.com/google/flatbuffers/pull/6020/commits/44c7a4cf439b0a298720b5a448bcc243a882b0c9.patch";
> +      sha256 = "126xwkvnlc4ignjhxv9jygfd9j6kr1jx39hyk0ddpcmvzfqsccf4";
> +    })
> +  ];
> +
> +  doCheck = false;

It seems like they didn't build in the past. I preserved the existing behavior for 1.12.0.
