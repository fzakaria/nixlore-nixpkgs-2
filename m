From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubihsm-connector: init at 3.0.2
Date: Fri, 22 Apr 2022 10:31:50 +0000
Message-ID: <169682.rc856077104@nixpkgs.nixlore.dev>
In-Reply-To: <169682.rc855955584@nixpkgs.nixlore.dev>
References: <169682@nixpkgs.nixlore.dev> <169682.rc855955584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169682#discussion_r856077104
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/yubihsm-connector/default.nix b/pkgs/tools/security/yubihsm-connector/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libusb ];
> +
> +  meta = with lib; {
> +    homepage = "https://developers.yubico.com/yubihsm-connector/";
> +    maintainers = with maintainers; [ matthewcroughan ];
> +    license = licenses.apsl20;

Whoops!
