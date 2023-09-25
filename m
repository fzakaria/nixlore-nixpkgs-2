From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grimblast: init at unstable-2023-09-06
Date: Mon, 25 Sep 2023 22:03:05 +0000
Message-ID: <241197.r1642958729@nixpkgs.nixlore.dev>
In-Reply-To: <241197@nixpkgs.nixlore.dev>
References: <241197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241197#pullrequestreview-1642958729
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Some feedback:
- Use sourceRoot instead of cd'ing during buildPhase
- Don't default hyprland to null (we do it on hypr-contrib to avoid having to consume the hyprland flake)
- Wrap with hyprpicker to allow for the `--freeze` functionality
