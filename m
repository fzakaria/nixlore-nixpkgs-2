From: "dag-h" <dag-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-keyring: unable to create new keyring
Date: Tue, 24 May 2022 14:05:07 +0000
Message-ID: <174099.c1135974195@nixpkgs.nixlore.dev>
In-Reply-To: <174099@nixpkgs.nixlore.dev>
References: <174099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174099#issuecomment-1135974195
X-GitHub-Login: dag-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to have been the case, had a look at `systemd --user status gnome-keyring.service` and it was complaining about "The name org.gnome.keyring.SystemPrompter was not provided by any .service files". I added `gcr` to my user packages and the now it works!
