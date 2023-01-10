From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lens: 5.5.3 -> 6.3.0
Date: Tue, 10 Jan 2023 21:52:40 +0000
Message-ID: <209958.rc1066382029@nixpkgs.nixlore.dev>
In-Reply-To: <209958.rc1066304890@nixpkgs.nixlore.dev>
References: <209958@nixpkgs.nixlore.dev> <209958.rc1066304890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209958#discussion_r1066382029
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/lens/default.nix b/pkgs/applications/networking/cluster/lens/default.nix
> @@ -24,6 +24,9 @@ appimageTools.wrapType2 {
>      ''
>        mv $out/bin/${name} $out/bin/${pname}
>  
> +      wrapProgram $out/bin/${pname} \

Alright, I've fixed that.
