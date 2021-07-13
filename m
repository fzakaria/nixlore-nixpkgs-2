From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Tue, 13 Jul 2021 12:52:03 +0000
Message-ID: <124055.c879060267@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-879060267
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to do something like `systemd-run -p DynamicUser=yes -p StateDirectory=plausible -- your cmd`. If a `StateDirectory` is used, the DynamicUser will be named after and then you have an environment similar to the service itself.
