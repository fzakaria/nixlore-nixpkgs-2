From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-csxcad: init at unstable-2020-02-18
Date: Tue, 06 Oct 2020 17:09:49 +0000
Message-ID: <99695.rc500461297@nixpkgs.nixlore.dev>
In-Reply-To: <99695.patch.b13ae1a2ea2e@nixpkgs.nixlore.dev>
References: <99695@nixpkgs.nixlore.dev> <99695.patch.b13ae1a2ea2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99695#discussion_r500461297
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-csxcad/default.nix b/pkgs/development/python-modules/python-csxcad/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "CSXCAD";
> +    rev = "ef6e40931dbd80e0959f37c8e9614c437bf7e518";
> +    sha256 = "072s765jyzpdq8qqysdy0dld17m6sr9zfcs0ip2zk8c4imxaysnb";
> +  };
> +
> +  sourceRoot = "source/python";
> +
> +  buildInputs = [

for cross-compilation
```suggestion
  nativeBuildInputs = [
```
