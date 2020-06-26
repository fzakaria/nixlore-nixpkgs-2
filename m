From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frameioclient: add package to nixpkgs
Date: Fri, 26 Jun 2020 18:20:25 +0000
Message-ID: <91464.rc446340780@nixpkgs.nixlore.dev>
In-Reply-To: <91464.rc446338680@nixpkgs.nixlore.dev>
References: <91464@nixpkgs.nixlore.dev> <91464.rc446338680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91464#discussion_r446340780
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/frameioclient/default.nix b/pkgs/development/python-modules/frameioclient/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3ec2dd0be305a6249f365b23210ec8f554288752899bceae82c133264c720092";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    urllib3 ] ++ lib.optionals (pythonOlder "3.8") [

LGTM otherwise
