From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSUserEnv: Allow having custom /opt in the FHS environment
Date: Sun, 27 Jun 2021 06:42:02 +0000
Message-ID: <128126.c869111419@nixpkgs.nixlore.dev>
In-Reply-To: <128126@nixpkgs.nixlore.dev>
References: <128126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128126#issuecomment-869111419
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildFHSUserEnv` still points to `buildFHSUserChroot`. Nevertheless, I updated `buildFHSUserEnvBubblewrap` in the same way and updated the commit message accordingly.
