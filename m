From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Thu, 22 Jul 2021 07:17:57 +0000
Message-ID: <130380.c884704684@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-884704684
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Would you like to try running io.elementary.switchboard from the terminal

sure. it does work when started from terminal or application menu. the issue only happens when started from dock

i see the crash report in the journal and it's because wingpanel-a11y is not installed, as you said
