From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_noto-fonts-emoji:_unstable-2019-10-22_?= =?utf-8?q?=E2=86=92_unstable-2020-08-20;_twitter-color-emoji:_12.1.5_?= =?utf-8?q?=E2=86=92_13.0.1?=
Date: Wed, 26 Aug 2020 17:05:42 +0000
Message-ID: <96315.rc477454715@nixpkgs.nixlore.dev>
In-Reply-To: <96315.patch.ca08d77b3b0b@nixpkgs.nixlore.dev>
References: <96315@nixpkgs.nixlore.dev> <96315.patch.ca08d77b3b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96315#discussion_r477454715
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/afdko/default.nix b/pkgs/development/python-modules/afdko/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0wid4l70bxm297xgayyrgw5glhp6n92gh4sz1nd4rncgf1ziz8ck";
> +  };
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
