From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'Unit fprintd.service could not be found
Date: Tue, 06 Apr 2021 11:04:14 +0000
Message-ID: <116291.c814031457@nixpkgs.nixlore.dev>
In-Reply-To: <116291@nixpkgs.nixlore.dev>
References: <116291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116291#issuecomment-814031457
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applications added to `environment.systemPackages` are not made available to `systemd` - that's intended behaviour. Set `services.fprintd.enable = true;` which will pull in what you need.
