From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-notify_push fails to start
Date: Sun, 23 Jul 2023 17:53:43 +0000
Message-ID: <244712.c1646907827@nixpkgs.nixlore.dev>
In-Reply-To: <244712@nixpkgs.nixlore.dev>
References: <244712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244712#issuecomment-1646907827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe some dependency on nextcloud is missing or nextcloud reports early that it is ready while it isn't. If you restart the notify service after some time, does it then work?
