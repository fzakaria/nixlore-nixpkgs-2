From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sat, 12 Mar 2022 22:37:23 +0000
Message-ID: <162624.c1065977342@nixpkgs.nixlore.dev>
In-Reply-To: <162624@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#issuecomment-1065977342
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be documented, that this module requires a reverse proxy that serves `/static` separately. Sample configs: https://github.com/netbox-community/netbox/blob/develop/contrib/nginx.conf and https://github.com/netbox-community/netbox/blob/develop/contrib/apache.conf

In the [documentation of netbox](https://netbox.readthedocs.io/en/stable/installation/3-netbox/#schedule-the-housekeeping-task) it is recommended, to run `manage.py housekeeping` daily.
