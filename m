From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotify-cli-linux: init at 1.6.0
Date: Tue, 27 Oct 2020 20:54:57 +0000
Message-ID: <101547.rc513023637@nixpkgs.nixlore.dev>
In-Reply-To: <101547.rc513011813@nixpkgs.nixlore.dev>
References: <101547@nixpkgs.nixlore.dev> <101547.rc513011813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101547#discussion_r513023637
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lyricwikia/default.nix b/pkgs/development/python-modules/lyricwikia/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0l5lkvr3299x79i7skdiggp67rzgax3s00psd1zqkxfysq27jvc8";
> +  };
> +
> +  buildInputs = [ pytestrunner ];
> +  propagatedBuildInputs = [ six beautifulsoup4 requests ];
> +  doCheck = false;

Did so in the most recent commit.
