From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncplay: fix client tls support
Date: Sun, 18 Jun 2023 04:12:05 +0000
Message-ID: <238076.rc1233187384@nixpkgs.nixlore.dev>
In-Reply-To: <238076.patch.aefce34bc550@nixpkgs.nixlore.dev>
References: <238076@nixpkgs.nixlore.dev> <238076.patch.aefce34bc550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238076#discussion_r1233187384
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncplay/default.nix b/pkgs/applications/networking/syncplay/default.nix
> @@ -30,10 +31,11 @@ buildPythonApplication rec {
>        url = "https://github.com/Syncplay/syncplay/commit/b62b038cdf58c54205987dfc52ebf228505ad03b.patch";
>        hash = "sha256-pSP33Qn1I+nJBW8T1E1tSJKRh5OnZMRsbU+jr5z4u7c=";
>      })
> +    ./trusted_certificates.patch

Might be worthwhile adding a link to https://github.com/NixOS/nixpkgs/pull/238091#issuecomment-1594820450
