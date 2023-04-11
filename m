From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Tue, 11 Apr 2023 23:50:58 +0000
Message-ID: <225322.c1504284107@nixpkgs.nixlore.dev>
In-Reply-To: <225322@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#issuecomment-1504284107
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the flatpak & AUR packages of mullvad-browser, I noticed they're creating a `system-install` file.
At first, I thought this was flatpak-specific. But turns out this actually changes the browser's behaviour.

I've updated the PR, and it's generally working now.
