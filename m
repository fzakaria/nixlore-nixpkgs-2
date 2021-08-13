From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Fri, 13 Aug 2021 12:02:31 +0000
Message-ID: <130380.c898409536@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-898409536
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to split `touchegg` to `touchegg` and `pantheon.touchegg` so default user experience on other DEs won't change.

Seems that GNOME Epiphany also needs patching, I will also create a `pantheon.epiphany` package for this.

- https://github.com/elementary/browser/blob/main/dark-style.patch
- https://github.com/elementary/browser/blob/main/navigation-buttons.patch

Update: Done.
