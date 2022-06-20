From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 08:42:16 +0000
Message-ID: <158486.c1160151656@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1160151656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that Apptainer 1.0.2 has been released, and it would be okay to drop `singularity-legacy`. However, it comes with a risk of backward incompatibility (at least no _full_ backward compatibility is guarenteed after dropping).

Thats fine. We drop old stuff all the time and are not fully backwards compatible. We already have a section in the changelog that things changed and might break, so it should be fine.

> By the way, should we just remove "$out/bin/run-singularity"?

I don't know. I am not using the software.
