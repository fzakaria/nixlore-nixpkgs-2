From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: make wireless.interfaces mandatory
Date: Sun, 06 Jun 2021 15:45:19 +0000
Message-ID: <125288.c855419211@nixpkgs.nixlore.dev>
In-Reply-To: <125288@nixpkgs.nixlore.dev>
References: <125288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125288#issuecomment-855419211
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin This assertion is behind a gate `networking.wireless.enable`. Are you sure it's not enabled somewhere in your configuration?
