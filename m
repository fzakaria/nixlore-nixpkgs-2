From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zrepl: init
Date: Mon, 01 Mar 2021 17:48:14 +0000
Message-ID: <113090.c788142263@nixpkgs.nixlore.dev>
In-Reply-To: <113090@nixpkgs.nixlore.dev>
References: <113090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113090#issuecomment-788142263
X-GitHub-Login: Maxwell-lt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Baughn I'm guessing you meant to link this file: https://github.com/Baughn/machine-config/blob/master/modules/zrepl.nix

I'm also using Baughn's zrepl module, though I added the ability to specify the name of a push job separately from the server CN, which is required if you want multiple push jobs to the same sink, to support multiple root pools (in my case, a fast SSD pool and a "slow" HDD pool)
https://github.com/Maxwell-lt/machine-configuration/blob/master/services/zrepl.nix
