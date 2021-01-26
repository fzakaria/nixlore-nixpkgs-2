From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2instanceconnectcli: init at 1.0.2
Date: Tue, 26 Jan 2021 01:50:16 +0000
Message-ID: <110629.rc564161568@nixpkgs.nixlore.dev>
In-Reply-To: <110629.rc564122967@nixpkgs.nixlore.dev>
References: <110629@nixpkgs.nixlore.dev> <110629.rc564122967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110629#discussion_r564161568
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix b/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.0.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-VaCyCnEhSx1I3bNo57p0IXf92+tO1tT7KSUXzO1IyIU=";
> +  };
> +
> +  propagatedBuildInputs = [ boto3 ];

Looks like it is, thanks.
