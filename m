From: "gp2112" <gp2112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.3.0 -> 4.3.1
Date: Thu, 08 Sep 2022 06:18:06 +0000
Message-ID: <190243.rc965546347@nixpkgs.nixlore.dev>
In-Reply-To: <190243.patch.4fa8e635e2b1@nixpkgs.nixlore.dev>
References: <190243@nixpkgs.nixlore.dev> <190243.patch.4fa8e635e2b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190243#discussion_r965546347
X-GitHub-Login: gp2112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -116,10 +115,6 @@ python3.pkgs.buildPythonApplication {
>  
>    pytestFlagsArray = [ "electrum/tests" ];
>  
> -  disabledTests = [
> -    "test_loop"  # test tries to bind 127.0.0.1 causing permission error

also, there is no need to ignore this test anymore
