From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Mon, 20 Jun 2022 16:53:22 +0000
Message-ID: <158486.c1160665157@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1160665157
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any big reason to introduce `singularity-legacy`, rather than just call it `singularity`? Apptainer does not appear to be concerned with claiming that name. It may not be very precise not to mention `apptainer/singularity`, but it would be less confusing


EDIT: or rather, as suggested in a conversation above, keep `singularity = callPackage .../sylabs-singularity { }` and abandon the EOL `singularity-legacy`
