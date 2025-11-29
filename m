From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use systemd Out-Of-Memory Killer
Date: Sat, 29 Nov 2025 23:55:01 +0000
Message-ID: <113903.c3592034174@nixpkgs.nixlore.dev>
In-Reply-To: <113903@nixpkgs.nixlore.dev>
References: <113903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113903#issuecomment-3592034174
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, my understanding is still that the default configuration it shouldn't be able to kill anything, so I'm obviously missing something here, thanks for pointing that out!

My understanding is that an half-configured systemd-oom is problematic -- it's limited in what it can kill when memory pressure happens, so it likely can't kill the culprit and will likely just kill some random slice instead..
(But I must have been understanding that wrong too if it's killing things in the default settings...)
