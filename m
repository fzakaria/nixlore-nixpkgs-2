From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quivira: init at 4.1
Date: Thu, 22 Dec 2022 17:13:47 +0000
Message-ID: <167228.rc1055676029@nixpkgs.nixlore.dev>
In-Reply-To: <167228.patch.2c498bff9c96@nixpkgs.nixlore.dev>
References: <167228@nixpkgs.nixlore.dev> <167228.patch.2c498bff9c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167228#discussion_r1055676029
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/quivira/default.nix b/pkgs/data/fonts/quivira/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  '';
> +
> +  sha256 = "Hhl+0Oc5DDohOpBbEARMunMYCpr6nn4X6RgpQeEksNo=";
> +  meta = with lib; {
> +    description = "a free Unicode font in the OpenType format which is supported by every usual office program or printer";
> +    homepage = "http://www.quivira-font.com/";
> +    license = licenses.publicDomain;
> +    # From the homeapge: "If you try to install Quivira on a Mac,

homepage
