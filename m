From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-notify_push fails to start
Date: Sun, 23 Jul 2023 20:26:01 +0000
Message-ID: <244712.c1646951873@nixpkgs.nixlore.dev>
In-Reply-To: <244712@nixpkgs.nixlore.dev>
References: <244712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244712#issuecomment-1646951873
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restarting the service does not change the outcome.

As for a missing dependency, I don't think that's the issue: the logs from the after-start script show that everything is OK leading to the 405 (with a warning about using HTTP, which is fine since I'm connecting to `localhost`).
