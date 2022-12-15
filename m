From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 15 Dec 2022 12:41:49 +0000
Message-ID: <201859.c1353003820@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1353003820
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, there are about 40 individual packages left and it's been a month since the PR was opened.

From a quick check: some looks really dead[^1] (trustedGrub, pam_usb, mod_python, dia, ecryptfs-helper), some are mostly unmaintained upstream (tvheadend, gitstats, hexio, manta, strelka, oni2, cppcms, retrofe), some downstream (afl, apfelgrid, applgrid, neuron-mpi, gnubg), some are absolete (gnome_python, gnome_python_desktop) and some have a python3 version and can be dropped (mod_wsgi2, z3_4_4_0, foundationdb50, foundationdb51, foundationdb52, foundationdb60).

The only packages that look worth not-breaking in unstable are mongodb, cassandra and apache-storm. However, I don't think anyone will come up with a fix unless they're marked as broken. Can we move on?

[^1]: Stuff like "NEWS: Nov. 22 2008 - Released version 1.2!"
