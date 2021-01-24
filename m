From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.26 -> 6.0.27
Date: Sun, 24 Jan 2021 12:05:29 +0000
Message-ID: <110668.rc563282141@nixpkgs.nixlore.dev>
In-Reply-To: <110668.rc563276194@nixpkgs.nixlore.dev>
References: <110668@nixpkgs.nixlore.dev> <110668.rc563276194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110668#discussion_r563282141
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/metasploit/gemset.nix b/pkgs/tools/security/metasploit/gemset.nix
> @@ -1401,4 +1401,4 @@
>      };
>      version = "2.4.2";
>    };
> -}
> +}

Hmmm, that's wired...`update.sh` is generating this file and the script was not touched for months.
