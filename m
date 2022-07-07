From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 07 Jul 2022 23:18:33 +0000
Message-ID: <158486.c1178359209@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1178359209
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `singularity` is now actually singularity-ce rather than the branch pre-apptainer fork. CE forked off singularity quite some time ago so I'm not sure this is a good idea. I'm still in favour of keeping `singularity` pointed to the old branch apptainer was forked off while it is receiving updates, and then removing it entirely when it is EOL.

Otherwise PR looks good to me.
