From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to upgrade due to click-8.1.3 not supported for interpreter python 2.7
Date: Sun, 27 Nov 2022 10:17:40 +0000
Message-ID: <203198.c1328213986@nixpkgs.nixlore.dev>
In-Reply-To: <203198@nixpkgs.nixlore.dev>
References: <203198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203198#issuecomment-1328213986
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi you may be using `pythonPackages.click` in your configuration, due to a migration to `click` version  `8.1.3`, it is now only available for `python3`
