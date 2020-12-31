From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patroni: 1.6.5 -> 2.0.1
Date: Thu, 31 Dec 2020 06:05:54 +0000
Message-ID: <108019.rc550405104@nixpkgs.nixlore.dev>
In-Reply-To: <108019.patch.fc165165eb6e@nixpkgs.nixlore.dev>
References: <108019@nixpkgs.nixlore.dev> <108019.patch.fc165165eb6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108019#discussion_r550405104
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysyncobj/default.nix b/pkgs/development/python-modules/pysyncobj/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ cryptography ];
> +  checkInputs = [ pytestCheckHook ];
> +  pytestFlagsArray = [ "test_syncobj.py" ];
> +
> +  meta = with lib; {
> +    description = "A library for replicating your python class between multiple servers, based on raft protocol";

should be succinct
```suggestion
    description = "Replicate your python class between multiple servers, based on raft protocol";
```
