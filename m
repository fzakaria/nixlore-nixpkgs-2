From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsubsync: init at 0.4.25
Date: Mon, 02 Oct 2023 00:39:01 +0000
Message-ID: <258465.rc1342214165@nixpkgs.nixlore.dev>
In-Reply-To: <258465@nixpkgs.nixlore.dev>
References: <258465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258465#discussion_r1342214165
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/ffsubsync/default.nix b/pkgs/tools/video/ffsubsync/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "ffsubsync";
> +  version = "0.4.25";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "smacke";
> +    repo = pname;

```suggestion
    repo = pname;
    repo = "ffsubsync";
```

Avoid using `pname` here
