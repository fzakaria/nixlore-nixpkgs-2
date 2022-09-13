From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certbot: init
Date: Tue, 13 Sep 2022 10:25:11 +0000
Message-ID: <190826.c1245210021@nixpkgs.nixlore.dev>
In-Reply-To: <190826@nixpkgs.nixlore.dev>
References: <190826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190826#issuecomment-1245210021
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be concerned about module developers and users accidentally using this module over the standard acme module. If this is to exist I think there should be a warning informing about the more standard way of doing this on nixos.
