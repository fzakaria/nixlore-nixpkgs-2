From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redfishtool: init at 1.1.8
Date: Fri, 13 Oct 2023 14:09:49 +0000
Message-ID: <260447.rc1358321203@nixpkgs.nixlore.dev>
In-Reply-To: <260447.rc1358278261@nixpkgs.nixlore.dev>
References: <260447@nixpkgs.nixlore.dev> <260447.rc1358278261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260447#discussion_r1358321203
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redfishtool/package.nix b/pkgs/by-name/re/redfishtool/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [ requests python-dateutil ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A Python34 program that implements a command line tool for accessing the Redfish API.";
> +    homepage = "https://github.com/DMTF/Redfishtool";
> +    license = licenses.unfree;

i was unsure when I read their license so I based the license on the Package Request which stated that it was proprietary. Will resolve all these issues. Thanks
