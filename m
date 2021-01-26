From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ec2instanceconnectcli: init at 1.0.2
Date: Tue, 26 Jan 2021 17:21:25 +0000
Message-ID: <110629.rc564690192@nixpkgs.nixlore.dev>
In-Reply-To: <110629.rc564162245@nixpkgs.nixlore.dev>
References: <110629@nixpkgs.nixlore.dev> <110629.rc564162245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110629#discussion_r564690192
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix b/pkgs/tools/virtualization/ec2instanceconnectcli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  # has no tests
> +  doCheck = false;
> +  
> +  pythonImportsCheck = [ "ec2instanceconnectcli" ];
> +
> +  meta = with lib; {
> +    description = "Command Line Interface for AWS EC2 Instance Connect";
> +    homepage = "https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Connect-using-EC2-Instance-Connect.html";

Updated and rebased.
