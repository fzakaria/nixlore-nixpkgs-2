From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app2: init at 2.1.2
Date: Wed, 26 Jul 2023 12:50:54 +0000
Message-ID: <243049.rc1274911424@nixpkgs.nixlore.dev>
In-Reply-To: <243049.rc1274897789@nixpkgs.nixlore.dev>
References: <243049@nixpkgs.nixlore.dev> <243049.rc1274897789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243049#discussion_r1274911424
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -117,6 +117,10 @@ buildPythonPackage rec {
>      multimediaEnabled = withMultimedia;
>      webKitEnabled = withWebKit;
>      WebSocketsEnabled = withWebSockets;
> +    connectivityEnabled = withConnectivity;
> +    locationEnabled = withLocation;
> +    serialPortEnabled = withSerialPort;
> +    toolsEnabled = withTools;

Should we also sort the other uses of those flags for pyqt5 while we're at it?
