From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 42.8.0.22907
Date: Tue, 12 Jul 2022 13:49:03 +0000
Message-ID: <181211.c1181784536@nixpkgs.nixlore.dev>
In-Reply-To: <181211@nixpkgs.nixlore.dev>
References: <181211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181211#issuecomment-1181784536
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for such a quick review, @SuperSandro2000!

I added all your suggestions.
I just learnt about `passthru.updateScript`, so moved `update.sh` script there. Also used `update-source-version` to update version, url, and checksum in `webex.nix` file.
