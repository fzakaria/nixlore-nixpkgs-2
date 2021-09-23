From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trafficserver: avoid builtins.readFile
Date: Thu, 23 Sep 2021 06:59:48 +0000
Message-ID: <138964.c925551128@nixpkgs.nixlore.dev>
In-Reply-To: <138964@nixpkgs.nixlore.dev>
References: <138964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138964#issuecomment-925551128
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I converted the YAML to JSON and put the two files next to the `trafficserver.nix` (now `default.nix`).
This way it should be easier to regenerate the file when trafficserver is update.
