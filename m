From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add timetagger
Date: Tue, 21 Dec 2021 09:14:29 +0000
Message-ID: <151364.c998603807@nixpkgs.nixlore.dev>
In-Reply-To: <151364@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364#issuecomment-998603807
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the handling for port and bind addr: Maybe these should be options for the `run.py` script upstream provides. I think this cannot  (should not) be fixed in nixpkgs but upstream - With options (optionally with default values to not break backwards compatibility) for the `run.py` script.
