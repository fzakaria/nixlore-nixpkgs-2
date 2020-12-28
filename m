From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.6.1 -> 13.7.1
Date: Mon, 28 Dec 2020 20:10:32 +0000
Message-ID: <107558.c751849264@nixpkgs.nixlore.dev>
In-Reply-To: <107558@nixpkgs.nixlore.dev>
References: <107558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107558#issuecomment-751849264
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading one of our gitlab servers, I had to flush the feature_flag configuration files before the gitlab service would start:
`rm -rf /var/gitlab/state/config/feature_flags/*`
