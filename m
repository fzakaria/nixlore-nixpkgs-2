From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] cairo: 1.16.0 -> 1.18.0
Date: Tue, 26 Sep 2023 14:06:11 +0000
Message-ID: <257301.c1735614417@nixpkgs.nixlore.dev>
In-Reply-To: <257301@nixpkgs.nixlore.dev>
References: <257301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257301#issuecomment-1735614417
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only build fixes for this in GNOME 45 PR so far are 2968007ad4786fd9a3ea731a7b91f31ac5f282cb and cd6c696b0dbc03961c8f6127c767c18007803fb8 if you wish to do this in separate PR (we have no non-linux testing so far - but the GNOME 45 does need at least cairo 1.17.0 for librsvg, glycin-loaders, loupe, etc)
