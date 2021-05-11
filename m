From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtfeedback: init at unstable-2018-09-03
Date: Tue, 11 May 2021 08:53:56 +0000
Message-ID: <121934.rc629978519@nixpkgs.nixlore.dev>
In-Reply-To: <121934.patch.d4af467dc1e2@nixpkgs.nixlore.dev>
References: <121934@nixpkgs.nixlore.dev> <121934.patch.d4af467dc1e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121934#discussion_r629978519
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtfeedback/default.nix b/pkgs/development/libraries/qtfeedback/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      -exec sed -i -e '/^QMAKE_PRL_BUILD_DIR/d' {} \;
> +  '';
> +
> +  meta = with lib; {
> +    description = "Qt Tactile Feedback";
> +    homepage = "https://github.com/qt/qtfeedback";
> +    license = with licenses; [ lgpl3Only /* or */ gpl2Plus ];
> +    maintainers = with maintainers; [ dotlambda ];

@OPNA2608 Should I add you?
