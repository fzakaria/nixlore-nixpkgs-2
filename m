From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: not able to make calls
Date: Wed, 16 Sep 2020 15:56:30 +0000
Message-ID: <98082.c693500544@nixpkgs.nixlore.dev>
In-Reply-To: <98082@nixpkgs.nixlore.dev>
References: <98082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98082#issuecomment-693500544
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "Unable to query Audio Devices" error sounds Nix specific. Maybe due to a missing (on demand) runtime dependency?

@ymarkus you could try to figure out what's going wrong with tools like `strace`.
