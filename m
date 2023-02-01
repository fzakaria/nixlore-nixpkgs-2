From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: add manpages to output
Date: Wed, 01 Feb 2023 01:41:41 +0000
Message-ID: <210300.rc1092664001@nixpkgs.nixlore.dev>
In-Reply-To: <210300.patch.bf22adffaba1@nixpkgs.nixlore.dev>
References: <210300@nixpkgs.nixlore.dev> <210300.patch.bf22adffaba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210300#discussion_r1092664001
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -14,6 +15,8 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "q4U9iWCa1zg8sA+6pPNejt6v/41WGIKN5wITJCrCqQE=";
>    };

```suggestion
  };
  
  outputs = [
    "out"
    "man"
  ];
```
