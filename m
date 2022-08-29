From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oauth2_proxy systemd service needs dependency on network-online.target
Date: Mon, 29 Aug 2022 11:17:58 +0000
Message-ID: <188764.c1230146109@nixpkgs.nixlore.dev>
In-Reply-To: <188764@nixpkgs.nixlore.dev>
References: <188764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188764#issuecomment-1230146109
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PhilippWoelfel I think you're right, it should be `network-online.target`. Could you create a PR with your changes?
