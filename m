From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-notify_push fails to start
Date: Fri, 26 Jan 2024 22:45:57 +0000
Message-ID: <244712.c1912793670@nixpkgs.nixlore.dev>
In-Reply-To: <244712@nixpkgs.nixlore.dev>
References: <244712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244712#issuecomment-1912793670
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, the reason it didn't work was that I was missing `config.services.nextcloud.https = true`, and that probably didn't interact well with other configurations I setup.
