From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord update check is not getting disabled on fresh installs
Date: Fri, 20 Jan 2023 13:30:50 +0000
Message-ID: <211197.c1398394809@nixpkgs.nixlore.dev>
In-Reply-To: <211197@nixpkgs.nixlore.dev>
References: <211197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211197#issuecomment-1398394809
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussion on discord revealed that when the user has a read-only `settings.json` (such as when it's installed through home-manager), the wrapper prints some spurious errors. This should probably be fixed at the same time.
