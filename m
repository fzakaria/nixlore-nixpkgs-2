From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Add tests
Date: Tue, 03 May 2022 18:28:16 +0000
Message-ID: <171421.c1116422643@nixpkgs.nixlore.dev>
In-Reply-To: <171421@nixpkgs.nixlore.dev>
References: <171421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171421#issuecomment-1116422643
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible for the test jobs to simulate mouse presses on the desktop? Currently, calamares doesn't seem to have any sort of automated or headless install process. We could however make tests for the individual modules similar to the way upstream calamares does it, see https://github.com/calamares/calamares/tree/calamares/src/modules/partition/tests
