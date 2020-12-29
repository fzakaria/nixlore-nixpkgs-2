From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 1.6.0 -> 2.0.0rc5
Date: Tue, 29 Dec 2020 03:06:58 +0000
Message-ID: <90272.rc549551722@nixpkgs.nixlore.dev>
In-Reply-To: <90272.patch.400213309ce3@nixpkgs.nixlore.dev>
References: <90272@nixpkgs.nixlore.dev> <90272.patch.400213309ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90272#discussion_r549551722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/printrun/default.nix b/pkgs/applications/misc/printrun/default.nix
> @@ -1,17 +1,16 @@
> [...]
> +  src = python36Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "0kgwjjq7b9p8prs4mjrydfjc758sm1p1l598hmgdxjxizj6j06qs";
>    };
>  
> -  propagatedBuildInputs = with python27Packages; [
> -    wxPython30 pyserial dbus-python psutil numpy pyopengl pyglet cython
> +  propagatedBuildInputs = with python36Packages; [

```suggestion
  propagatedBuildInputs = with python3Packages; [
```
