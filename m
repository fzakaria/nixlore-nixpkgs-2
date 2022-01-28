From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: improve configFile creation
Date: Fri, 28 Jan 2022 01:19:37 +0000
Message-ID: <156547.r865608567@nixpkgs.nixlore.dev>
In-Reply-To: <156547@nixpkgs.nixlore.dev>
References: <156547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156547#pullrequestreview-865608567
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me now. This PR now basically adds two assertions so that the user doesn't accidentally set `bind_host` and `bind_port` for the web interface which are intended to be configured by explicitly existing options.

Reviewed-by: CRTified <CRTified@users.noreply.github.com>
