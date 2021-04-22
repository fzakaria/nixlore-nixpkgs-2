From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-touchpad: init at 1.0.1
Date: Thu, 22 Apr 2021 01:40:05 +0000
Message-ID: <120127.rc618008874@nixpkgs.nixlore.dev>
In-Reply-To: <120127.patch.f96a6606d6c2@nixpkgs.nixlore.dev>
References: <120127@nixpkgs.nixlore.dev> <120127.patch.f96a6606d6c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120127#discussion_r618008874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/remote-touchpad/default.nix b/pkgs/tools/inputmethods/remote-touchpad/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  pname = "remote-touchpad";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +     owner = "unrud";
> +     repo = pname;
> +     rev = "v${version}";
> +     sha256 = "0zmbn4s3yhcgmijc96vja7zj2sh6q0nkybhqy0fwz6sqzk8hq02x";

```suggestion
    owner = "unrud";
    repo = pname;
    rev = "v${version}";
    sha256 = "0zmbn4s3yhcgmijc96vja7zj2sh6q0nkybhqy0fwz6sqzk8hq02x";
```
