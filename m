From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorboard: fix build
Date: Sat, 13 May 2023 16:03:29 +0000
Message-ID: <231669.rc1193008144@nixpkgs.nixlore.dev>
In-Reply-To: <231669.rc1192996806@nixpkgs.nixlore.dev>
References: <231669@nixpkgs.nixlore.dev> <231669.rc1192996806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231669#discussion_r1193008144
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
> @@ -26,7 +26,7 @@ buildPythonPackage rec {
>    pname = "tensorboard";
>    version = "2.11.0";
>    format = "wheel";
> -  disabled = pythonOlder "3.6" || pythonAtLeast "3.11";

I have taken into consideration your request of: "add a comment here clarifying what's going on"
But I don't know what to say. I have nothing to say. I suppose nothing is better than noise? I'd rather default to not say anything once I don't have anything to say. So for now, I consider the matter of lack of comment settled on my part at least.
Let me know the content of clarification if necessary.
